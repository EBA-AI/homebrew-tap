class AutoHouse < Formula
  desc "Standalone multi-language AST structural scanner, call tree, and scoped AI editor ( ah )"
  GITHUB_REPO = "EBA-AI/auto-house".freeze

  homepage "https://github.com/#{GITHUB_REPO}"
  version "0.7.9"
  license :cannot_represent # MITNC-1.1 ( see LICENSE )

  on_macos do
    on_arm do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "ed2fc1ed2e14f12d4c71b74123b6e30b61d3d74f8f5cf193058c7da7aaf0a13c"
    end
    on_intel do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "1c68da092eb0f969ad2af8eb4369ad926886ed88807b32dca0f635dae228dbfe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fc10fa1da982ec33880026d300fad8ee96b79ec713b600e4c6142b8a6cd276ec"
    end
    on_intel do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f96be22072e7957ac84596bc45ec63c41dddbe109cf766122feb9c805e65b63a"
    end
  end

  def install
    bin.install "ah"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ah --version")
  end
end
