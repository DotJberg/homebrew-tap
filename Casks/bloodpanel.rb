cask "bloodpanel" do
  version "0.1.0"
  sha256 "7315d476ab453476ae175071bd4b978edc079cac67780ac3d91db14b1d3d9175"

  url "https://github.com/DotJberg/bloodpanel/releases/download/v#{version}/BloodPanel-macos-arm64.dmg",
      verified: "github.com/DotJberg/bloodpanel/"
  name "BloodPanel"
  desc "Text editor for reading code and data"
  homepage "https://dotjberg.com/bloodpanel"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "BloodPanel.app"
  binary "#{appdir}/BloodPanel.app/Contents/MacOS/bloodpanel"

  zap trash: "~/Library/Application Support/BloodPanel"
end
