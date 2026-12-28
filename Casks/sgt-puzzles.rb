cask "sgt-puzzles" do
  version "0.20261228.12"
  sha256 "8efe2a0f6fc1b30f078aabf623a7e8450c371f0066b5cd1ff3d6bded092bbb6f"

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
