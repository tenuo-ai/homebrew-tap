cask "guestpass-app" do
  version "0.1.14"
  sha256 "d58ec9d1bbf4e7eb73a063b45ddad54567c3ea173c2d248da188ce73621d5a65"

  url "https://github.com/tenuo-ai/guestpass/releases/download/v#{version}/Guestpass-v#{version}-universal.dmg"
  name "Guestpass"
  desc "Menu-bar companion for turning any machine into a scoped MCP server"
  homepage "https://guest.tenuo.ai"

  depends_on macos: ">= :sonoma"

  app "Guestpass.app"
end
