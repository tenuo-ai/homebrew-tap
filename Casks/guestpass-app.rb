cask "guestpass-app" do
  version "0.1.16"
  sha256 "13231c21c39840cca08965a1895cac5915a42512295fe49f1882a9c7a3b73d27"

  url "https://github.com/tenuo-ai/guestpass/releases/download/v#{version}/Guestpass-v#{version}-universal.dmg"
  name "Guestpass"
  desc "Menu-bar companion for turning any machine into a scoped MCP server"
  homepage "https://guest.tenuo.ai"

  depends_on macos: :sonoma

  app "Guestpass.app"
end
