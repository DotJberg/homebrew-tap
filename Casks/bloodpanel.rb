cask "bloodpanel" do
  version "0.2.2"
  sha256 "37df10befc9e11b354b8dc21e82aefe4144ab12e3e5afcf1c5bdcf9991171cc9"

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
