cask "sfw-browser" do
  version "0.10.0"
  sha256 "8dfeb85d9e8949929a89c1d5749001daa309851c8dca49522388141fc20d6bfd"

  url "https://github.com/SFWBrowser/SFW-Browser/releases/download/v#{version}/SFW-Browser-macOS-#{version}.zip"
  name "SFW Browser"
  desc "Small see-through browser that hides with a panic key"
  homepage "https://sfwbrowser.vercel.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "SFW Browser.app"

  # The app isn't notarized by Apple, so macOS would refuse to open it. The checksum above is what vouches for it.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/SFW Browser.app"]
  end

  uninstall quit: "app.sfwb.browser"

  zap trash: [
    "~/Library/Application Support/SFW Browser",
    "~/Library/Caches/app.sfwb.browser",
    "~/Library/HTTPStorages/app.sfwb.browser",
    "~/Library/HTTPStorages/app.sfwb.browser.binarycookies",
    "~/Library/Preferences/app.sfwb.browser.plist",
    "~/Library/Saved Application State/app.sfwb.browser.savedState",
    "~/Library/WebKit/app.sfwb.browser",
  ]
end
