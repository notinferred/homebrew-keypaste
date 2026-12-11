cask "keypaste" do
  version "1.0.2"
  sha256 "ebdebe8426b32a3ac27549f38ce580d21b1f995062ca9c970b2d5f3a87be8901"

  url "https://dl.keypaste.com/v#{version}/keypaste-app-#{version}-osx-arm64.dmg"
  name "keypaste"
  desc "Password vault that gives AI agents a secret only when you allow it"
  homepage "https://keypaste.com/"

  livecheck do
    url "https://dl.keypaste.com/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "keypaste.app"
  # The command the app carries, linked onto PATH as the app's own Settings link does; the app updates both.
  binary "#{appdir}/keypaste.app/Contents/MacOS/keypaste"

  uninstall quit: "com.keypaste.app"

  # keypaste uninstall removes what keypaste added outside its folder, and keeps vaults and ~/.keypaste. Homebrew runs
  # uninstall's script on every upgrade and reinstall too, so it runs only under zap, after uninstall's quit has let
  # go of the app, which keypaste uninstall refuses to remove beneath.
  # Homebrew before 463e924193 (2026-10-08) moves the app back to its staged path before zap, so either path is tried.
  zap script: {
        executable: "/bin/sh",
        args:       ["-c", 'for k in "$@"; do [ -x "$k" ] && exec "$k" uninstall --yes; done; exit 0', "sh",
                     "#{appdir}/keypaste.app/Contents/MacOS/keypaste",
                     "#{staged_path}/keypaste.app/Contents/MacOS/keypaste"],
      },
      trash:  "~/Library/Preferences/com.keypaste.app.plist"

  caveats <<~EOS
    Before `brew uninstall --cask keypaste`, use Help › Uninstall keypaste… in the app, or run
    `keypaste uninstall`, to take keypaste out of your AI tools, your browsers and Open at login.
    Your vaults and ~/.keypaste stay.
  EOS
end
