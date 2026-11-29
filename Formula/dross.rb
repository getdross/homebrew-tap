# frozen_string_literal: true

class Dross < Formula
  desc "Yosr Dross: developer disk cleaner for macOS"
  homepage "https://dross.yosr.ai"
  license :cannot_represent
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/getdross/dross/releases/download/v0.5.1/dross-cli-aarch64-apple-darwin.tar.xz"
      sha256 "985a7aac4e82dab9a58d92a1089119ef4a9d628594ad223e8f83733994741d07"
    end
    on_intel do
      url "https://github.com/getdross/dross/releases/download/v0.5.1/dross-cli-x86_64-apple-darwin.tar.xz"
      sha256 "2576f40a5df4fae5feff0404a2a9dc1fae70b015efe86bfc96c289a86728622e"
    end
  end

  def install
    bin.install "dross"
  end

  test do
    assert_match "dross 0.5.1", shell_output("#{bin}/dross --version")
  end
end
