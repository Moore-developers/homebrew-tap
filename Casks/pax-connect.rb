cask "pax-connect" do
  version "2.1.2"
  sha256 "f004ba619082f86bf5aedc8679e3a0b89c214018dc1f98e1f26d0e17edfbc9c6"

  url "https://github.com/Moore-developers/pax-connect-app/releases/download/v#{version}/PaxConnect-#{version}-arm64.dmg",
      verified: "github.com/Moore-developers/pax-connect-app/"
  name "Pax Connect"
  desc "Native macOS sing-box proxy, AI token cost guard & 10-tool local MCP"
  homepage "https://paxproxy.org/"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "PaxConnect.app"

  zap trash: [
    "~/Library/Application Support/Pax Connect",
    "~/Library/Logs/Pax Connect",
  ]
end
