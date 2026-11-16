cask "windowshade" do
  version "1.0.22"

  on_arm do
    sha256 "62a6d4649a045c33bc38919406d8f51fb77d1809da926af01e444e88113b0870"

    url "https://github.com/surfine/WindowShade/releases/download/v#{version}/WindowShade-v#{version}.zip"
  end
  on_intel do
    sha256 "b30f07cb4283d1751550d9e5231164e77d21e00a969b95f6b909925c748e981a"

    url "https://github.com/surfine/WindowShade/releases/download/v#{version}/WindowShade-v#{version}-intel.zip"
  end

  name "WindowShade"
  desc "Roll a window up into its title bar and keep its place"
  homepage "https://windowshade.aaronlau.me/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "WindowShade.app"

  uninstall quit: "com.windowshade.prototype"

  # Application Support/WindowShade is left alone on purpose: it holds the
  # file shelf, which can contain the user's own files.
  zap trash: [
    "~/Library/Caches/com.windowshade.prototype",
    "~/Library/HTTPStorages/com.windowshade.prototype",
    "~/Library/Logs/WindowShade",
    "~/Library/Preferences/com.windowshade.prototype.plist",
    "~/Library/Saved Application State/com.windowshade.prototype.savedState",
  ]
end
