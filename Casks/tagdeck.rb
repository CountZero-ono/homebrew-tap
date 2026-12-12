cask "tagdeck" do
  version "1.2.0"
  sha256 "0808f818e59cb167d86c1c224858374112f8f06f94d57a2f7190fe3ccc557db7"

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
