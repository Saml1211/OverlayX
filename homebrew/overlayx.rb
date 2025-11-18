cask "overlayx" do
  version "1.0.0"
  # TODO: Calculate SHA256 after release: shasum -a 256 OverlayX.dmg
  sha256 "REPLACE_WITH_ACTUAL_SHA256"

  url "https://github.com/Saml1211/overlayx/releases/download/v#{version}/OverlayX.dmg"
  name "OverlayX"
  desc "Lightweight crosshair overlay for macOS"
  homepage "https://github.com/Saml1211/overlayx"

  depends_on macos: ">= :big_sur"

  app "OverlayX.app"

  zap trash: [
    "~/Library/Application Support/OverlayX",
    "~/Library/Preferences/com.saml1211.overlayx.plist",
    "~/Library/Caches/com.saml1211.overlayx",
  ]
end 