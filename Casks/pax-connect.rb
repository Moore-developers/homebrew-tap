cask "pax-connect" do
  version "1.7.1"
  sha256 "41d7720cfca095166ae0360fc15cdfe1ef5c78217d56bee450f2d789dc926a49"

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
