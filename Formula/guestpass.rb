class Guestpass < Formula
  desc "Turn any machine into a scoped MCP server"
  homepage "https://guest.tenuo.ai"
  version "0.1.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tenuo-ai/guestpass/releases/download/v0.1.16/guestpass-macos-arm64", using: :nounzip
      sha256 "8b5e88b07ee21167d209f2d1cc7e7b2ebe3996c7ef0bb9d2d94dcf331c323813"
    end

    on_intel do
      url "https://github.com/tenuo-ai/guestpass/releases/download/v0.1.16/guestpass-macos-x64", using: :nounzip
      sha256 "0df9731866fc30d2ef9dc783f3a72dd3da08311c19ee151e4f96bf51174a28a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tenuo-ai/guestpass/releases/download/v0.1.16/guestpass-linux-arm64", using: :nounzip
      sha256 "c7fc739c009cc92f53f491de3055282322c714481112904b114c580aa2fcae3b"
    end

    on_intel do
      url "https://github.com/tenuo-ai/guestpass/releases/download/v0.1.16/guestpass-linux-x64", using: :nounzip
      sha256 "94ef0415bde2fc478750bef7e109967862ef9134003837a9147868686c86a716"
    end
  end

  def install
    binary = Dir["guestpass-*"].first
    bin.install binary => "guestpass"
  end

  test do
    assert_match "guestpass #{version}", shell_output("#{bin}/guestpass --version")
  end
end
