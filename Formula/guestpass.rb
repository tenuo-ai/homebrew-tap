class Guestpass < Formula
  desc "Turn any machine into a scoped MCP server"
  homepage "https://guest.tenuo.ai"
  version "0.1.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tenuo-ai/guestpass/releases/download/v0.1.15/guestpass-macos-arm64", using: :nounzip
      sha256 "b0db79c8a862bbe4d6f57f820c25cfec6f25b7115a0304dd1459d321bd13d8db"
    end

    on_intel do
      url "https://github.com/tenuo-ai/guestpass/releases/download/v0.1.15/guestpass-macos-x64", using: :nounzip
      sha256 "003377a3a555e7f85d4aada14372f01b61fc281c4ed175d06c32e5b4d9da26d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tenuo-ai/guestpass/releases/download/v0.1.15/guestpass-linux-arm64", using: :nounzip
      sha256 "ee80c2bf6c2cba4745142ca6e469584e761ee7bf48935e2ac36125055cfd3221"
    end

    on_intel do
      url "https://github.com/tenuo-ai/guestpass/releases/download/v0.1.15/guestpass-linux-x64", using: :nounzip
      sha256 "e75cba6f4484069f2b774fd98f393afaf5adda65d59d6e121f9b910cba2be30d"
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
