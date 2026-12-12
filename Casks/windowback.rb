cask "windowback" do
  version "0.2.4"
  sha256 "21468d2129cd89b6b94fd8213a98031e08bf1e03e31d90370cc089cfd4c360d2"

  url "https://github.com/dct74/WindowBack/releases/download/v#{version}/WindowBack-#{version}.zip"
  name "WindowBack"
  desc "Pulls windows back onto the screen after an external display is unplugged"
  homepage "https://github.com/dct74/WindowBack"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "WindowBack.app"

  uninstall quit: "dev.dct74.windowback"

  zap trash: [
    "~/Library/Logs/WindowBack",
    "~/Library/Preferences/dev.dct74.windowback.plist",
  ]

  caveats <<~EOS
    WindowBack needs Accessibility permission to move other apps' windows:
    System Settings → Privacy & Security → Accessibility.

    If macOS refuses the first launch (the app is ad-hoc signed, not notarized):
      xattr -dr com.apple.quarantine "#{appdir}/WindowBack.app"

    Rebuilt/ad-hoc signed builds change their code signature, so the permission
    has to be re-granted after every `brew upgrade`.
  EOS
end
