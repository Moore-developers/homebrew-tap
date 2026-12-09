cask "pax-connect" do
  version "1.6.2"
  sha256 "bab3ba1af860a2bb6a7eb3b4ab8a434cb6586db842d3ee1c9b8db764b4707199"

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
