cask "runlight" do
  version "0.1.2"
  sha256 "b1d6ea52a35b0967bfa59285008e7b5a6d5e76292fbf7d77f251bebc552dfc5f"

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
