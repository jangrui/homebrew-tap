#!/usr/bin/env ruby
# frozen_string_literal: true

ROOT = File.expand_path("../..", __dir__)
EMPTY_SHA = "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
ARM_TOKEN = /arm64|aarch64|apple-silicon/i
INTEL_TOKEN = /x86_64|x64|amd64|intel/i

Issue = Struct.new(:path, :line, :code, :message)

class Package
  attr_reader :path, :kind, :name, :lines

  def initialize(path)
    @path = path
    @kind = path.start_with?("Casks/") ? :cask : :formula
    @name = File.basename(path, ".rb")
    @lines = File.read(File.join(ROOT, path), encoding: "UTF-8").lines.map(&:chomp)
  end

  def each_line
    @lines.each_with_index { |l, i| yield l, i + 1 }
  end

  def blocks(opener)
    result = []
    each_line do |l, n|
      next unless (m = l.match(/^(\s*)#{opener}\b.*\bdo\s*(\|.*\|)?\s*$/))

      indent = m[1]
      finish = (n...@lines.size).find { |i| @lines[i] =~ /^#{indent}end\s*$/ }
      result << [n, (finish || @lines.size) + 1]
    end
    result
  end

  def in_ranges?(n, ranges)
    ranges.any? { |s, e| n > s && n < e }
  end

  def livecheck_ranges
    @livecheck_ranges ||= blocks("livecheck")
  end

  def download_urls
    @download_urls ||= begin
      out = []
      each_line do |l, n|
        next if in_ranges?(n, livecheck_ranges)
        next unless (m = l.match(/^\s*url "([^"]*)"/))

        out << [n, m[1]]
      end
      out
    end
  end

  def electron_builder?
    @lines.any? { |l| l.include?("strategy :electron_builder") }
  end

  def version
    @lines.each { |l| return Regexp.last_match(1) if l =~ /^  version "([^"]+)"\s*$/ }
    nil
  end
end

class Linter
  def initialize
    @issues = []
  end

  def add(path, line, code, message)
    @issues << Issue.new(path, line, code, message)
  end

  def run
    tracked = `git -C #{ROOT} ls-files`.split("\n")
    check_layout(tracked)
    paths = tracked.grep(%r{\A(Casks|Formula)/[^/]+\.rb\z}).sort
    paths.each { |p| check_package(Package.new(p)) }
    check_readme(paths)
    report
  end

  def check_layout(tracked)
    tracked.each do |p|
      if p.end_with?(".rb") && p !~ %r{\A(Casks|Formula)/} && !p.start_with?(".github/scripts/")
        add(p, 1, "TAP001", "Ruby 包定义只能放在 Casks/<token>.rb 或 Formula/<name>.rb,auto-bump 与 tests 只扫这两层")
      end
      if p =~ %r{\A(Casks|Formula)/} && p !~ %r{\A(Casks|Formula)/[^/]+\.rb\z}
        add(p, 1, "TAP001", "Casks/ 与 Formula/ 下只允许顶层 .rb 文件")
      end
    end
  end

  def check_package(pkg)
    check_identity(pkg)
    check_livecheck(pkg)
    check_version(pkg)
    check_checksums(pkg)
    check_urls(pkg)
    check_arch(pkg)
    check_cask_dsl(pkg) if pkg.kind == :cask
    check_formula_arch_urls(pkg) if pkg.kind == :formula
  end

  def check_identity(pkg)
    first = pkg.lines.index { |l| !l.strip.empty? && !l.start_with?("#") } || 0
    head = pkg.lines[first].to_s
    if pkg.kind == :cask
      token = head[/\Acask "([^"]+)" do\z/, 1]
      add(pkg.path, first + 1, "TAP002", "cask token 必须与文件名一致: 期望 cask \"#{pkg.name}\" do") if token != pkg.name
    else
      expected = pkg.name.split(/[-_]/).map { |s| s[0].upcase + s[1..] }.join.gsub("@", "AT")
      klass = head[/\Aclass (\w+) < Formula\z/, 1]
      add(pkg.path, first + 1, "TAP002", "formula 类名必须与文件名对应: 期望 class #{expected} < Formula") if klass != expected
    end
  end

  def check_livecheck(pkg)
    count = pkg.livecheck_ranges.size
    return if count == 1

    add(pkg.path, 1, "TAP003", "必须且只能有一个 livecheck 块(auto-bump 依赖它取上游版本),当前 #{count} 个")
  end

  def check_version(pkg)
    top = []
    pkg.each_line do |l, n|
      if l =~ /^\s*version\s+:latest/
        add(pkg.path, n, "TAP010", "禁止 version :latest,auto-bump 无法比较版本")
      elsif l =~ /^  version "[^"]+"\s*$/
        top << n
      elsif l =~ /^\s+version "/ && !pkg.in_ranges?(n, pkg.livecheck_ranges)
        add(pkg.path, n, "TAP011", "version 只能写在顶层(两空格缩进),auto-bump 按 /^  version \"/ 改写")
      end
    end
    if top.size > 1
      add(pkg.path, top[1], "TAP011", "顶层 version 只能出现一次")
    elsif top.empty? && pkg.kind == :cask
      add(pkg.path, 1, "TAP011", "cask 必须有顶层 version \"x.y.z\"")
    elsif top.empty? && pkg.download_urls.size > 1
      add(pkg.path, 1, "TAP011", "多 url 的 formula 必须有顶层 version,auto-bump 按 \#{version} 展开各架构 url")
    end
  end

  def check_checksums(pkg)
    seen = {}
    pkg.each_line do |l, n|
      if l =~ /\bsha256\s+:no_check/
        add(pkg.path, n, "TAP010", "禁止 sha256 :no_check,auto-bump 只认 64 位十六进制字面量")
        next
      end
      l.scan(/(?:sha256|arm:|intel:)\s+"([^"]*)"/).flatten.each do |sha|
        next unless l =~ /\bsha256\b/ || l =~ /^\s+intel:\s+"/

        if sha !~ /\A[0-9a-f]{64}\z/
          add(pkg.path, n, "TAP012", "sha256 必须是 64 位小写十六进制,当前 #{sha.inspect}")
        elsif sha == EMPTY_SHA
          add(pkg.path, n, "TAP012", "sha256 是空文件的哈希,下载结果为空")
        elsif seen[sha]
          add(pkg.path, n, "TAP013", "与第 #{seen[sha]} 行 sha256 重复,多半是架构包填错或漏改")
        else
          seen[sha] = n
        end
      end
    end
  end

  def check_urls(pkg)
    ver = pkg.version
    pkg.download_urls.each do |n, url|
      if url.empty?
        add(pkg.path, n, "TAP014", "url 不能为空字符串")
        next
      end
      next if ver.nil? || !ver.include?(".") || pkg.electron_builder?
      next unless url.gsub(/#\{[^}]*\}/, "").include?(ver)

      add(pkg.path, n, "TAP015", "url 里写死了版本号 #{ver},应改用 \#{version} 插值,否则 bump 后仍下载旧包")
    end
  end

  def check_arch(pkg)
    pkg.each_line do |l, n|
      next unless l =~ /^\s*arch\s/

      m = l.match(/^  arch arm: "([^"]+)", intel: "([^"]+)"\s*$/)
      unless m
        add(pkg.path, n, "TAP016", "arch 必须写成单行 `arch arm: \"..\", intel: \"..\"`,auto-bump 用 sed 解析")
        next
      end
      add(pkg.path, n, "TAP017", "arch arm: 的值 #{m[1].inspect} 像 Intel 架构名") if m[1] =~ INTEL_TOKEN
      add(pkg.path, n, "TAP017", "arch intel: 的值 #{m[2].inspect} 像 ARM 架构名") if m[2] =~ ARM_TOKEN
    end
    { "on_arm" => INTEL_TOKEN, "on_intel" => ARM_TOKEN }.each do |block, wrong|
      pkg.blocks(block).each do |s, e|
        (s + 1...e).each do |n|
          url = pkg.lines[n - 1][/^\s*url "([^"]*)"/, 1]
          next unless url && url =~ wrong

          add(pkg.path, n, "TAP017", "#{block} 块里的 url 指向另一架构的包: #{url}")
        end
      end
    end
  end

  def check_formula_arch_urls(pkg)
    return if pkg.download_urls.size <= 1

    pkg.download_urls.each do |n, url|
      next if url.include?('#{version}')

      add(pkg.path, n, "TAP015", "多 url formula 的每个 url 都必须含 \#{version},auto-bump 据此推导新版地址")
    end
    %w[on_arm on_intel].each do |block|
      pkg.blocks(block).each do |s, e|
        body = pkg.lines[s...e - 1]
        urls = body.count { |l| l =~ /^\s*url "/ }
        shas = body.count { |l| l =~ /^\s*sha256 "/ }
        next if urls == shas && urls <= 1

        add(pkg.path, s, "TAP018", "#{block} 块里必须一个 url 配一个 sha256,当前 url #{urls} 个 / sha256 #{shas} 个")
      end
    end
  end

  def check_cask_dsl(pkg)
    apps = pkg.lines.filter_map { |l| l[/^  app "([^"]+)"/, 1] }.map { |a| File.basename(a) }
    pkg.each_line do |l, n|
      case l
      when /^\s*(preflight|postflight|uninstall_preflight|uninstall_postflight)\s+do\b/
        add(pkg.path, n, "TAP020", "#{Regexp.last_match(1)} do 块已弃用,改用 #{Regexp.last_match(1)}_steps do + run")
      when /\bsystem_command\b/
        add(pkg.path, n, "TAP020", "system_command 已从 cask DSL 移除,改用 *_steps 里的 run")
      when /\bverified:/
        add(pkg.path, n, "TAP020", "cask url 的 verified: 参数已弃用")
      end
    end
    pkg.blocks("postflight_steps").each do |s, e|
      body = pkg.lines[s...e - 1].join("\n")
      if body.include?('#{appdir}')
        add(pkg.path, s, "TAP021", "*_steps 里用 {{appdir}} 模板,不能用 \#{appdir} 插值")
      end
      next unless body.include?("/usr/bin/xattr")

      unless body =~ /"-rsd"/
        add(pkg.path, s, "TAP021", "xattr 去隔离必须用 -rsd(-s 容忍包内悬空符号链接)")
      end
      target = body[%r{"\{\{appdir\}\}/([^"]+)"}, 1]
      if target.nil? || !apps.include?(target)
        add(pkg.path, s, "TAP021", "xattr 目标 #{target.inspect} 与 app 名 #{apps.inspect} 不一致")
      end
    end
  end

  def check_readme(paths)
    readme = File.join(ROOT, "README.md")
    return unless File.exist?(readme)

    text = File.read(readme, encoding: "UTF-8")
    links = text.scan(%r{\]\(\./((?:Casks|Formula)/[^)]+\.rb)\)}).flatten
    (paths - links).each do |p|
      add("README.md", 1, "TAP030", "收录表缺少 #{p},新增包要同步登记")
    end
    (links - paths).each do |p|
      line = text.lines.index { |l| l.include?("(./#{p})") }.to_i + 1
      add("README.md", line, "TAP030", "收录表链接的 #{p} 不存在,删包或改名后要同步")
    end
  end

  def report
    if @issues.empty?
      puts "tap lint: OK"
      return 0
    end
    @issues.sort_by { |i| [i.path, i.line] }.each do |i|
      puts "#{i.path}:#{i.line}: #{i.code} #{i.message}"
      puts "::error file=#{i.path},line=#{i.line},title=#{i.code}::#{i.message}" if ENV["GITHUB_ACTIONS"]
    end
    puts "tap lint: #{@issues.size} 个问题"
    1
  end
end

exit Linter.new.run
