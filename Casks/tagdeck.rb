cask "tagdeck" do
  version "1.0.0"
  sha256 "d401e57de12a54164610573f42f71ad6de3918e2f226398986a7a6e186234514"

  url "https://github.com/CountZero-ono/tagdeck/releases/download/v#{version}/TagDeck-#{version}-macos-universal.dmg",
      verified: "github.com/CountZero-ono/tagdeck/"
  name "TagDeck"
  desc "Quiet, fast tag studio and library organizer for large music collections"
  homepage "https://count-zero.org/tagdeck"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "TagDeck.app"

  zap trash: [
    "~/Library/Application Support/dev.tagdeck.tagdeck",
    "~/Library/Caches/dev.tagdeck.tagdeck",
    "~/Library/Preferences/dev.tagdeck.tagdeck.plist",
  ]
end
