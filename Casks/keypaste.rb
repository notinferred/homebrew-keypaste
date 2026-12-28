cask "keypaste" do
  arch arm: "arm64", intel: "x64"

  version "1.1.0"
  sha256 arm:   "45f26abe5676b014b8a05067f52d2390f22edb7f32d4fcf9da85b725e95997bc",
         intel: "4536c042a6bb55244ec856b889c3a25f49e51d8809f3cc678d84f218ab5e769d"

  url "https://dl.keypaste.com/v#{version}/keypaste-app-#{version}-osx-#{arch}.dmg"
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
  depends_on macos: :sequoia

  app "keypaste.app"
  # The command the app carries, linked onto PATH as the app's own Settings link does; the app updates both.
  binary "#{appdir}/keypaste.app/Contents/MacOS/keypaste"

  uninstall quit: "com.keypaste.app"

  # keypaste uninstall removes what keypaste added outside its folder, and keeps vaults and ~/.keypaste. Homebrew runs
  # uninstall's script on every upgrade and reinstall too, so it runs only under zap, after uninstall's quit has let
  # go of the app, which keypaste uninstall refuses to remove beneath.
  # Its exit 9 leaves only AI tools it has named for the person, so zap goes on; any other failure still stops it.
  # Homebrew before 463e924193 (2026-10-08) moves the app back to its staged path before zap, so either path is tried.
  zap script: {
        executable: "/bin/sh",
        args:       ["-c", 'for k; do [ -x "$k" ] || continue; "$k" uninstall --yes || [ $? = 9 ]; exit; done', "sh",
                     "#{appdir}/keypaste.app/Contents/MacOS/keypaste",
                     "#{staged_path}/keypaste.app/Contents/MacOS/keypaste"],
      },
      trash:  "~/Library/Preferences/com.keypaste.app.plist"

  caveats <<~EOS
    To remove all of keypaste, use Help › Uninstall keypaste… in the app, or run `keypaste uninstall`:
    it takes keypaste out of your AI tools and your browsers and runs this cask's uninstall itself.
    `brew uninstall --cask keypaste` alone leaves those. Your vaults stay.
  EOS
end
