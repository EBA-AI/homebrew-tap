class AutoHouse < Formula
  desc "Standalone multi-language AST structural scanner, call tree, and scoped AI editor ( ah )"
  GITHUB_REPO = "EBA-AI/auto-house".freeze

  homepage "https://github.com/#{GITHUB_REPO}"
  version "0.7.7"
  license :cannot_represent # MITNC-1.1 ( see LICENSE )

  on_macos do
    on_arm do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "4f89c46db135433120109153e0e71a2c88a784ad5395611881d8bbc33da1c3a2"
    end
    on_intel do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "4bb7d5efc4ffe0f918a1f15338acbf352b0db5a10675e1673c4a7cfca93a16b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e5229c808ed7a078f50c7d4302f81da4d0daef9441ef6ea659840a85a55c598b"
    end
    on_intel do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b217d621828c841975303f14fb8da2e37c285c945cd9a55d1e9a26c3e674c5ca"
    end
  end

  def install
    bin.install "ah"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ah --version")
  end
end
