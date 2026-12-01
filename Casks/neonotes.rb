cask "neonotes" do
  version "1.1.2"
  sha256 "d91323b19c5250329b3a4be371432227156212a49b0c219cd54d12379852d777"

  url "https://github.com/lodev09/neonotes/releases/download/v#{version}/NeoNotes-#{version}.dmg"
  name "NeoNotes"
  desc "Menu bar app for markdown notes"
  homepage "https://github.com/lodev09/neonotes"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "NeoNotes.app"

  zap trash: [
    "~/Library/Application Scripts/com.lodev09.NeoNotes",
    "~/Library/Containers/com.lodev09.NeoNotes",
  ]
end
