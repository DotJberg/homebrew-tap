cask "bloodpanel" do
  version "0.2.0"
  sha256 "97bbe16cdc1b695a2985ad73ef99c97314e0aaa53bb94476aeb21e28ee67a619"

  url "https://github.com/DotJberg/bloodpanel/releases/download/v#{version}/BloodPanel-macos-arm64.dmg",
      verified: "github.com/DotJberg/bloodpanel/"
  name "BloodPanel"
  desc "Text editor for reading code and data"
  homepage "https://dotjberg.com/bloodpanel"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "BloodPanel.app"
  binary "#{appdir}/BloodPanel.app/Contents/MacOS/bloodpanel"
  binary "#{appdir}/BloodPanel.app/Contents/MacOS/bloodpanel", target: "bp"

  zap trash: "~/Library/Application Support/BloodPanel"
end
