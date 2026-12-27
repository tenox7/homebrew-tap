cask "findwindow" do
  version "1.0.1"
  sha256 "05a093cef91b7dc847d0c68a44463a55491b04f823fdbec4ee1e6b4425b753f3"

  url "https://github.com/tenox7/findwindow/releases/download/#{version}/FindWindow.dmg"
  name "FindWindow"
  desc "Find a window by name and bring it to the front"
  homepage "https://github.com/tenox7/findwindow"

  depends_on macos: :sonoma

  app "FindWindow.app"

  uninstall quit: "com.github.tenox7.findwindow"

  zap trash: "~/Library/Preferences/com.github.tenox7.findwindow.plist"
end
