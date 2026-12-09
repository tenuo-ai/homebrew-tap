cask "guestpass-app" do
  version "0.1.15"
  sha256 "7e43e206eff7d42a84b7942e5a904813875dfdfaf5e77a6c4908a6bcfe4f3cf1"

  url "https://github.com/tenuo-ai/guestpass/releases/download/v#{version}/Guestpass-v#{version}-universal.dmg"
  name "Guestpass"
  desc "Menu-bar companion for turning any machine into a scoped MCP server"
  homepage "https://guest.tenuo.ai"

  depends_on macos: :sonoma

  app "Guestpass.app"
end
