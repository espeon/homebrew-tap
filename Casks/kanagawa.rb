cask "kanagawa" do
  version "0.1.0"
  sha256 :no_check

  url "https://github.com/espeon/Kanagawa/releases/download/v#{version}/Kanagawa-#{version}-macOS.dmg"
  name "Kanagawa"
  desc "Native SwiftUI YouTube Music client for macOS"
  homepage "https://github.com/espeon/Kanagawa"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"

  app "Kanagawa.app"

  zap trash: [
    "~/Library/Application Support/vg.nat.Kanagawa",
    "~/Library/Caches/vg.nat.Kanagawa",
    "~/Library/HTTPStorages/vg.nat.Kanagawa",
    "~/Library/Preferences/vg.nat.Kanagawa.plist",
    "~/Library/Saved Application State/vg.nat.Kanagawa.savedState",
  ]

  caveats <<~EOS
    Kanagawa GitHub Releases are ad-hoc signed without Apple notarization.
    If macOS Gatekeeper blocks launching it, install with:
      brew install --cask --no-quarantine espeon/tap/kanagawa
    or clear the quarantine attribute after installation:
      xattr -dr com.apple.quarantine /Applications/Kanagawa.app
  EOS
end
