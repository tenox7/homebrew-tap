cask "findwindow" do
  version "1.0.0"
  sha256 "3a1f096eabea59fe8abc9da0ea97ff0f2c26ad0beade7e6b8f76100724fbd71c"

  url "https://github.com/tenox7/findwindow/releases/download/#{version}/FindWindow.dmg"
  name "FindWindow"
  desc "Find a window by name and bring it to the front"
  homepage "https://github.com/tenox7/findwindow"

  depends_on macos: :sonoma

  app "FindWindow.app"

  uninstall quit: "com.github.tenox7.findwindow"

  zap trash: "~/Library/Preferences/com.github.tenox7.findwindow.plist"
end
