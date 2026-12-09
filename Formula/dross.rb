# frozen_string_literal: true

class Dross < Formula
  desc "Yosr Dross: developer disk cleaner for macOS"
  homepage "https://dross.yosr.ai"
  license :cannot_represent
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/getdross/dross/releases/download/v0.6.0/dross-cli-aarch64-apple-darwin.tar.xz"
      sha256 "455296e3a84011bd1b997ec95c8e5203fe4a8f5ccad01262a6e81039c671d185"
    end
    on_intel do
      url "https://github.com/getdross/dross/releases/download/v0.6.0/dross-cli-x86_64-apple-darwin.tar.xz"
      sha256 "22c896ae7f1a997319a337614fe5a0b79445e245a4dfa8137809df895859a4bc"
    end
  end

  def install
    bin.install "dross"
  end

  test do
    assert_match "dross 0.6.0", shell_output("#{bin}/dross --version")
  end
end
