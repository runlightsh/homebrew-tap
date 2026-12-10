cask "runlight" do
  version "0.1.3"
  sha256 "0edf4a3d3f146dd7ef14decb54e80a381519bc73f43a12b81744951eaa4c436d"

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
