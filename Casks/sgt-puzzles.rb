cask "sgt-puzzles" do
  version "0.20261228.10"
  sha256 "94ddb85c9b26767cab851b3fa130fc6e59320ad6a9934414e386a77ba755427e"

  url "https://github.com/nickvigilante/puzzles/releases/download/v#{version}/Puzzles-#{version}.dmg"
  name "Simon Tatham's Puzzle Collection"
  desc "Collection of small one-player logic puzzles"
  homepage "https://www.chiark.greenend.org.uk/~sgtatham/puzzles/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Puzzles.app"

  zap trash: [
    "~/Library/Preferences/uk.org.greenend.chiark.sgtatham.puzzles.plist",
    "~/Library/Saved Application State/uk.org.greenend.chiark.sgtatham.puzzles.savedState",
  ]
end
