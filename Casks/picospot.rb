cask "picospot" do
  version "0.0.1"
  sha256 "cdf8d31cf6e63b32c3a18052c074ec3d1e079bf4c5bef233be6dd1b7a8f1b0e6"

  url "https://github.com/Dachacho/picospot/releases/download/v#{version}/PicoSpot-v#{version}-macos-arm64.zip"
  name "PicoSpot"
  desc "1.6 MB pure AppKit standalone macOS menu bar Spotify client"
  homepage "https://github.com/Dachacho/picospot"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "PicoSpot.app"

  caveats <<~EOS
    PicoSpot is ad-hoc signed. If you did not pass --no-quarantine, clear Gatekeeper quarantine once:
      xattr -cr /Applications/PicoSpot.app

    You also need the official Spotify Soloist binary (macOS Apple Silicon):
      https://developer.spotify.com/documentation/soloist/downloads
  EOS

  zap trash: [
    "~/Library/Application Support/PicoSpot",
    "~/Library/Caches/PicoSpot",
    "~/Library/Preferences/com.picospot.app.plist",
  ]
end
