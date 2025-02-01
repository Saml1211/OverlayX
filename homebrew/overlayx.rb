cask "overlayx" do
  version "1.0.0"
  sha256 "REPLACE_WITH_ACTUAL_SHA256"

  url "https://github.com/yourusername/overlayx/releases/download/v#{version}/OverlayX.dmg"
  name "OverlayX"
  desc "Lightweight crosshair overlay for macOS"
  homepage "https://github.com/yourusername/overlayx"

  depends_on macos: ">= :big_sur"

  app "OverlayX.app"

  zap trash: [
    "~/Library/Application Support/OverlayX",
    "~/Library/Preferences/com.yourusername.overlayx.plist",
    "~/Library/Caches/com.yourusername.overlayx",
  ]
end 