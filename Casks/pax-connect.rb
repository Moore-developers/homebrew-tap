cask "pax-connect" do
  version "1.11.0"
  sha256 "ba61c0023a1c2f83378abc1816da5020e59c579b71fe86d16b45fa0a99cb6ac8"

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
