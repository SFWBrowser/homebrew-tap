cask "sfw-browser" do
  version "0.9.0"
  sha256 "ab7c2173085899eff6866a72d443283ed886f9b0e3c970ba4290d8ff4a30d6af"

  url "https://github.com/SFWBrowser/SFW-Browser/releases/download/v#{version}/SFW-Browser-macOS-#{version}.zip",
      verified: "github.com/SFWBrowser/SFW-Browser/"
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
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/SFW Browser.app"]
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
