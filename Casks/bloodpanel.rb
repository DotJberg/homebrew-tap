cask "bloodpanel" do
  version "0.2.1"
  sha256 "cb1676098ceb74b3b4cbf05a404146e574938cbe8f166831eb7b5be4812709a4"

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
