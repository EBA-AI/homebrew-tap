class AutoHouse < Formula
  desc "Standalone multi-language AST structural scanner, call tree, and scoped AI editor ( ah )"
  GITHUB_REPO = "youba-eba/auto-house".freeze

  homepage "https://github.com/#{GITHUB_REPO}"
  version "0.7.3"
  license :cannot_represent # MITNC-1.1 ( see LICENSE )

  on_macos do
    on_arm do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "deb80886b69e4a156305a37b994b72cd7e000b649d4a0b881a7b879ba732aed2"
    end
    on_intel do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "19d570466a6d2da73d95fd5d5df4b2bf9ae2af699361ddbe7d1dd482cf8fc7e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5ab2691357ab0b2f27e54a361bce6aca89fb889b0dd335481dec4c77a2bb2a7f"
    end
    on_intel do
      url "https://github.com/#{GITHUB_REPO}/releases/download/v#{version}/auto-house-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "16e35d65ef11cb0f3b945bb28cf5b418dc6ff85ec25b10349af5a63059e399c8"
    end
  end

  def install
    bin.install "ah"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ah --version")
  end
end
