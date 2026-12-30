class AutoHouse < Formula
  desc "Standalone multi-language AST structural scanner, call tree, and scoped AI editor ( ah )"
  GITHUB_REPO = "EBA-AI/auto-house".freeze

  homepage "https://github.com/#{GITHUB_REPO}"
  version "0.7.5"
  license :cannot_represent # MITNC-1.1 ( see LICENSE )

  on_macos do
    on_arm do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "d8785649f8fe77294bfef5a121e42daa9ceb5f996ca7e4807169229818eab651"
    end
    on_intel do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "c2251c17ce4d14e59b848b956c1d4ab0d88fa38c78ff22bfcef5f1d1ec02d9b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e759cd5bf7f1aba49b5f20b543a657ee2053f4b05330ac7c91e3e303a02b8a0c"
    end
    on_intel do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "22c4ada71d07966eff306780ca7b6686d83fbd49343a7ecc7aa4c656599dd756"
    end
  end

  def install
    bin.install "ah"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ah --version")
  end
end
