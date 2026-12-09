class Guestpass < Formula
  desc "Turn any machine into a scoped MCP server"
  homepage "https://guest.tenuo.ai"
  version "0.1.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tenuo-ai/guestpass/releases/download/v0.1.14/guestpass-macos-arm64", using: :nounzip
      sha256 "dfe4e756ac03a9215741a77237795523f776b410030f6b726bb9cdc947091bc1"
    end

    on_intel do
      url "https://github.com/tenuo-ai/guestpass/releases/download/v0.1.14/guestpass-macos-x64", using: :nounzip
      sha256 "18d427c08d0637da5333e0c4a09ada0c5723e49d0789f48f77ef43aac068980e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tenuo-ai/guestpass/releases/download/v0.1.14/guestpass-linux-arm64", using: :nounzip
      sha256 "a4ea6bf5bbe2e969c06e804c6c5f333c5592675db98e4eff48ac1181b87a7f15"
    end

    on_intel do
      url "https://github.com/tenuo-ai/guestpass/releases/download/v0.1.14/guestpass-linux-x64", using: :nounzip
      sha256 "f3157c5a97d0cb5342a278b4db6de698fca8fe49be32913eb741639cea2ef33f"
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
