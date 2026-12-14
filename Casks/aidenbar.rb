cask "aidenbar" do
  version "0.1.1"
  sha256 "4db2db9e5bfb522935a8f238540e304c7aeb39bfc155b11a765614af7e3beb63"

  url "https://github.com/PPACI/aiden-bar/releases/download/v#{version}/AidenBar-#{version}-universal.zip"
  name "AidenBar"
  desc "Native macOS menu bar app for the Fellow Aiden coffee maker"
  homepage "https://github.com/PPACI/aiden-bar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "AidenBar.app"

  zap trash: [
    "~/Library/Preferences/com.ppaci.aiden-bar.plist",
  ]

  caveats <<~EOS
    AidenBar is ad-hoc signed (not Apple-notarized).
    If macOS Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/AidenBar.app
  EOS
end
