# Source of the cask in ailtonvivaz/homebrew-tap (Casks/trail.rb). The release workflow copies this
# file there and rewrites only the `version` and `sha256` lines, so edit the cask HERE.
cask "trail" do
  version "0.7.0"
  sha256 "a8f1170073a899859137f954f2ac44e1f5a05a0eef6e92e7c36f46bfc496db7c"

  url "https://github.com/ailtonvivaz/trail/releases/download/v#{version}/Trail-#{version}.dmg"
  name "Trail"
  desc "Run, inspect and automate iOS and Android devices"
  homepage "https://github.com/ailtonvivaz/trail"

  # Apple Silicon only (the DMG is arm64). The app itself needs macOS 26.3; Homebrew expresses only the
  # major, so 26.0-26.2 installs and then fails at launch. Revisit if the deployment target drops.
  depends_on arch: :arm64
  depends_on macos: :tahoe

  # The app updates itself (Sparkle); `brew upgrade` leaves it alone unless --greedy.
  auto_updates true

  app "Trail.app"
  # The command line tool and the daemon travel inside the app; this puts `trail` on the PATH.
  binary "#{appdir}/Trail.app/Contents/MacOS/trail"

  zap trash: [
    "~/Library/Application Support/Trail",
    "~/Library/Caches/app.vivaz.Trail",
    "~/Library/Preferences/app.vivaz.Trail.plist",
    "~/Library/Saved Application State/app.vivaz.Trail.savedState",
  ]
end
