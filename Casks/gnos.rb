cask "gnos" do
  arch arm: "aarch64"

  version "0.2.3"
  sha256 "eb2c7263a2b332c874d3d8f2ebca593813e4f8450555b3cd0b4c24d8574e980d"

  url "https://github.com/GnosApp/Gnos/releases/download/v#{version}/Gnos.app.tar.gz"
  name "Gnos"
  desc "Reading, notes, and study workspace"
  homepage "https://github.com/GnosApp/Gnos"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "Gnos.app"

  # Unsigned/unnotarized build — Gatekeeper flags it "damaged" otherwise.
  # Strips the quarantine attribute brew itself applies on download so a
  # normal `brew install --cask gnos` just works without a manual xattr
  # step. Real fix later is code-signing + notarizing the release build.
  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-d", "com.apple.quarantine", "#{appdir}/Gnos.app"],
                    sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.gnos.dev",
    "~/Library/Preferences/com.gnos.dev.plist",
    "~/Library/Saved Application State/com.gnos.dev.savedState",
  ]
end
