cask "voco" do
  version "0.2.0"
  sha256 "27c0a2cdecde137e71440073d346f5cd741f5cba6be7e3ec9e5c5480e10be27c"

  url "https://github.com/kashyaparun25/voco/releases/download/v#{version}/Voco_#{version}_aarch64.dmg",
      verified: "github.com/kashyaparun25/voco/"
  name "Voco"
  desc "Private, on-device voice dictation & meeting notes"
  homepage "https://github.com/kashyaparun25/voco"

  depends_on macos: ">= :monterey"
  depends_on arch: :arm64

  app "Voco.app"

  # Voco is ad-hoc signed (free open-source app, not notarized). Clear the
  # Gatekeeper quarantine flag so it launches without "unidentified developer"
  # prompts. Safe here: the binary came straight from the project's GitHub Release.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Voco.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.kashy.voco",
    "~/Library/Caches/com.kashy.voco",
    "~/Library/Preferences/com.kashy.voco.plist",
    "~/Library/Saved Application State/com.kashy.voco.savedState",
  ]
end
