cask "gas" do
  version "1.0.39"
  sha256 "0de19e59fa44e9af419bfa4ab627e3b6a11c08aa183648fe1c3af791ebba6f0e"

  url "https://github.com/gilador/gas/releases/download/v#{version}/gas-#{version}.dmg"
  name "gas"
  desc "Claude, Codex and Grok plan limits in the menu bar"
  homepage "https://github.com/gilador/gas"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "gas.app"

  zap trash: [
    "~/Library/Application Support/gas",
    "~/Library/Preferences/com.gilad.agentusage.plist",
  ]

  caveats <<~EOS
    gas is free and open source, so it isn't notarized by Apple.
    The first time you open it, macOS blocks it. To allow it:
      1. Open gas from Applications, and click Done when macOS warns you.
      2. Open System Settings → Privacy & Security.
      3. Scroll to Security, and click "Open Anyway" next to gas.
    gas then lives in the menu bar and updates itself.
  EOS
end
