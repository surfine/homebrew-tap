cask "windowshade" do
  # 版本号取发布 tag：包名里仍是 1.0.21，tag 是 1.0.21.1（同一天重发，build 20261110.01）。
  version "1.0.21.1"

  on_arm do
    sha256 "58aade88c8ca8786ef73d605408c7fb9786015781e81c3fd6dd15421f6a14be1"

    url "https://github.com/surfine/WindowShade/releases/download/v1.0.21.1/WindowShade-v1.0.21.zip"
  end
  on_intel do
    sha256 "8705170fd2874a8bea7ab49dec1a3173435d3258427a794da25653c7399cacbb"

    url "https://github.com/surfine/WindowShade/releases/download/v1.0.21.1/WindowShade-v1.0.21-intel.zip"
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
