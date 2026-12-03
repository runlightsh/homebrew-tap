cask "runlight" do
  version "0.1.1"
  sha256 "50345120f90169e4471052746a4d99dff1e5bdae4f7b5c18a54f236298c129b9"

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
