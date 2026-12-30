class AutoHouse < Formula
  desc "Standalone multi-language AST structural scanner, call tree, and scoped AI editor ( ah )"
  GITHUB_REPO = "youba-eba/auto-house".freeze

  homepage "https://github.com/#{GITHUB_REPO}"
  version "0.7.4"
  license :cannot_represent # MITNC-1.1 ( see LICENSE )

  on_macos do
    on_arm do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "63e7da76fc8a6aaf688f84685677a50d859832891f4bb8104ebeb412bcdbd5c4"
    end
    on_intel do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "a5cc9e0ed46483e932ddd6ba4b7932d3c375341769d5b77fb88e7750810ebc50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dd167e0a7377563a1904d02cf531ef17dd9cb4fb5e64eab168e3a9b10c0fc94d"
    end
    on_intel do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1cf5bb251d1dea73664cc6b5809f0c7dbb8c97200cf9da5a9c5c3c13fee5a662"
    end
  end

  def install
    bin.install "ah"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ah --version")
  end
end
