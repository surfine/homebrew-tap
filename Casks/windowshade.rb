cask "windowshade" do
  version "1.0.23"

  on_arm do
    sha256 "6a1b58c089d34c4d46d6bf9d6dbfe0da548fc1e79e15eb0216362cd8f13fc5ac"

    url "https://github.com/surfine/WindowShade/releases/download/v#{version}/WindowShade-v#{version}.zip"
  end
  on_intel do
    sha256 "e6d091f4132f7982ba939c5f572f8aaae3abea389affbd84253fd33da9cc6bd4"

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
