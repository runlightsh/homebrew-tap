cask "runlight" do
  version "0.1.0"
  sha256 "2381185a32cbfe1d3823fd529680af8827212ad272fb45fbf3c533314138120a"

  url "https://github.com/runlightsh/runlight-mac/releases/download/v#{version}/Runlight-#{version}.dmg",
      verified: "github.com/runlightsh/runlight-mac/"
  name "Runlight"
  desc "Menu bar stats for your own Runlight web analytics"
  homepage "https://runlight.sh/mac/"

  livecheck do
    url "https://runlight.sh/mac/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Runlight.app"

  zap trash: [
    "~/Library/Application Scripts/sh.runlight.mac",
    "~/Library/Containers/sh.runlight.mac",
  ]
end
