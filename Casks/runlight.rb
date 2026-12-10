cask "runlight" do
  version "0.1.4"
  sha256 "f00f7744c658c91aa498baca09aa1e7a0804ed1bdabe51fd5f9124e2cec36127"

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
