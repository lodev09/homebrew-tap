cask "tokeimenyu" do
  version "1.4.3"
  sha256 "08c1824c1137fd70769ceff36f6ee8ec5119377057e5c1d3da59097fc2d37ae3"

  url "https://github.com/lodev09/tokeimenyu/releases/download/v#{version}/TokeiMenyu.dmg"
  name "TokeiMenyu"
  desc "Menu bar app for tracking Claude and Codex usage limits"
  homepage "https://github.com/lodev09/tokeimenyu"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "TokeiMenyu.app"

  zap trash: [
    "~/Library/Caches/com.lodev09.tokeimenyu",
    "~/Library/HTTPStorages/com.lodev09.tokeimenyu",
    "~/Library/Preferences/com.lodev09.tokeimenyu.plist",
  ]
end
