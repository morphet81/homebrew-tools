class Scrutiny < Formula
  desc "Code review and ticket implementation CLI for AI agent skills"
  homepage "https://github.com/morphet81/scrutiny"
  version "0.9.4"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/morphet81/scrutiny/releases/download/v0.9.4/scrutiny-aarch64-apple-darwin"
    sha256 "2649ef865b6ef3896ffed9ccc609e020a69d3f6f0fae1bd3fed951c7cf54f999"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/morphet81/scrutiny/releases/download/v0.9.4/scrutiny-x86_64-unknown-linux-gnu"
    sha256 "deb46aceaa29c04c75170797b36f5e232a460d525ef27cc2897afb85f3d27a8c"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/morphet81/scrutiny/releases/download/v0.9.4/scrutiny-aarch64-unknown-linux-gnu"
    sha256 "8bb5ad8f40f46d12f63359173bacecb0799a3ef6e327a37c980c76d6f97823fd"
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
