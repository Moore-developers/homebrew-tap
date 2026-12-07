cask "pax-connect" do
  version "1.0.2"
  sha256 "7ca1e64d6ee07e1686eba2f79886904d28c050d27ca61ade8f9ccc1a2231d5fa"

  url "https://github.com/Moore-developers/pax-connect-app/releases/download/v#{version}/PaxConnect-#{version}-arm64.dmg",
      verified: "github.com/Moore-developers/pax-connect-app/"
  name "Pax Connect"
  desc "Native macOS 26 sing-box proxy, AI token cost advisor & 59-tool local MCP"
  homepage "https://paxproxy.org/"

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "PaxConnect.app"

  zap trash: [
    "~/Library/Application Support/Pax Connect",
    "~/Library/Logs/Pax Connect",
  ]
end
