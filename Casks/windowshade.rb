cask "windowshade" do
  version "1.0.21"

  on_arm do
    sha256 "5044aa098d2de501571381b07a27c9cbb3affa8ff26ed0063e034d8b45938c27"

    url "https://github.com/surfine/WindowShade/releases/download/v#{version}/WindowShade-v#{version}.zip"
  end
  on_intel do
    sha256 "b90c3a0723c72183d96632c7282ebe71dfcc528083537c9f2ed89d24dda7be35"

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
