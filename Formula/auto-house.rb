class AutoHouse < Formula
  desc "Standalone multi-language AST structural scanner, call tree, and scoped AI editor ( ah )"
  GITHUB_REPO = "EBA-AI/auto-house".freeze

  homepage "https://github.com/#{GITHUB_REPO}"
  version "0.7.8"
  license :cannot_represent # MITNC-1.1 ( see LICENSE )

  on_macos do
    on_arm do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "1d693f6fbd5414976da123e743575437bf2d9f01f70aa22c676b10c99684d9ac"
    end
    on_intel do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "6fe98fa4306f3a87e4eac4f7441f766a258b845f5a12298aae70f5440e6336f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "532bf3b5a7cd7d4f92dd6bb7d808164446e494c0e0a7bc34f6468dd3356666ba"
    end
    on_intel do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "64fb37c15dd39f7d571cb88c7df53fc63830dab2c8553668ae2c220d24b0884f"
    end
  end

  def install
    bin.install "ah"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ah --version")
  end
end
