cask "animenyu" do
  version "1.3.2"
  sha256 "47e62a13d3ccd2ceef5289683858f5536730bf332b1d52be4b0de947496c8f44"

  url "https://github.com/lodev09/animenyu/releases/download/v#{version}/AniMenyu-#{version}.dmg"
  name "AniMenyu"
  desc "Menu bar app for tracking currently airing anime on AniList"
  homepage "https://github.com/lodev09/animenyu"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AniMenyu.app"

  zap trash: [
    "~/Library/Caches/com.lodev09.animenyu",
    "~/Library/HTTPStorages/com.lodev09.animenyu",
    "~/Library/Preferences/com.lodev09.animenyu.plist",
  ]
end
