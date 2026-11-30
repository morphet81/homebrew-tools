class Scrutiny < Formula
  desc "Code review and ticket implementation CLI for AI agent skills"
  homepage "https://github.com/morphet81/scrutiny"
  version "0.9.3"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/morphet81/scrutiny/releases/download/v0.9.3/scrutiny-aarch64-apple-darwin"
    sha256 "862abb6372a6564a122d22bade1bdd87a2eefa54dbddf47b3cb4ce307baeb19b"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/morphet81/scrutiny/releases/download/v0.9.3/scrutiny-x86_64-unknown-linux-gnu"
    sha256 "b6239473df19eb424bf6d0a090fb832ba3550ada9da11e0edd6bba08a830ae1d"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/morphet81/scrutiny/releases/download/v0.9.3/scrutiny-aarch64-unknown-linux-gnu"
    sha256 "a1892f087528fae79e6aa4d39b1045b0dca8d2b82a598f47cd10282c3b398aeb"
  else
    odie "scrutiny: unsupported platform (macOS Apple Silicon or Linux amd64/arm64 only)"
  end

  def install
    binary = Dir["scrutiny-*"].find { |p| File.file?(p) }
    odie "Could not find scrutiny binary in download" if binary.nil?

    bin.install binary => "scrutiny"
  end

  test do
    assert_predicate bin/"scrutiny", :executable?
  end
end
