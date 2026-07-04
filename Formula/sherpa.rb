class Sherpa < Formula
  desc "Local-first, evidence-backed codebase intelligence"
  homepage "https://github.com/sre0089/sherpa"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sre0089/sherpa/releases/download/v0.1.2/sherpa-0.1.2-macos-arm64.tar.gz"
      sha256 "b34f6109fd502e2d0337ec81a850cf242341307f7ff36099d691dbe6f2f178bd"
    else
      url "https://github.com/sre0089/sherpa/releases/download/v0.1.2/sherpa-0.1.2-macos-x86_64.tar.gz"
      sha256 "6c8bf1c85a53c0d13b7355958f5dab3ec27a306324a3facbfc205e53d116dcab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sre0089/sherpa/releases/download/v0.1.2/sherpa-0.1.2-linux-x86_64.tar.gz"
      sha256 "9e4d409ac5081f9f196e3e986b0c0e02cb460d818a9e5495620cf216f1f974e6"
    end
  end

  def install
    bin.install "bin/sherpa"
    bin.install "bin/sherpa-server"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/sherpa --version").strip
  end
end
