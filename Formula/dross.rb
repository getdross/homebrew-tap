# frozen_string_literal: true

class Dross < Formula
  desc "Yosr Dross: developer disk cleaner for macOS"
  homepage "https://dross.yosr.ai"
  license :cannot_represent
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/getdross/dross/releases/download/v0.5.0/dross-cli-aarch64-apple-darwin.tar.xz"
      sha256 "a03339fd1ccd9651bb9a58f1370847d0981409f2b32740ab5355d610a8be7268"
    end
    on_intel do
      url "https://github.com/getdross/dross/releases/download/v0.5.0/dross-cli-x86_64-apple-darwin.tar.xz"
      sha256 "f58475083d49508c533c42dbc1f330a597a5b75b64b6fdcdce0821d94ed45fd6"
    end
  end

  def install
    bin.install "dross"
  end

  test do
    assert_match "dross 0.5.0", shell_output("#{bin}/dross --version")
  end
end
