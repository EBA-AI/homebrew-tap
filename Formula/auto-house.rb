class AutoHouse < Formula
  desc "Standalone multi-language AST structural scanner, call tree, and scoped AI editor ( ah )"
  GITHUB_REPO = "EBA-AI/auto-house".freeze

  homepage "https://github.com/#{GITHUB_REPO}"
  version "0.7.6"
  license :cannot_represent # MITNC-1.1 ( see LICENSE )

  on_macos do
    on_arm do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "3af99bfd4bf9777b7bf8c2abc7a2cc1decb7bae99144527e20d3e1d273f3a1c5"
    end
    on_intel do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "ab6d1f1c703ff1ed4e181ef84a038a47f3ae8363cfbb7d7d96304e6ab69e3337"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0a10c95da39f5525c8295e8e04115f8699bdbb7a27b96086a933fc451ac57286"
    end
    on_intel do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "763717b93c7bc57ca3ca8eb96381884f9e73ec2ad97830f08ab5a26c4f64a914"
    end
  end

  def install
    bin.install "ah"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ah --version")
  end
end
