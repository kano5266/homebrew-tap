cask "capsule-papers" do
  version "0.2"
  sha256 "57fcc43e26ecd888b33d35534fe16ec45754938158c568680fe61dcd536de30a"

  url "https://github.com/kano5266/capsule-papers/releases/download/v#{version}/Capsule-Papers.dmg"
  name "Capsule Papers"
  desc "Paper library for LaTeX writers, its papers kept as plain files"
  homepage "https://github.com/kano5266/capsule-papers"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Capsule Papers.app"
  binary "#{appdir}/Capsule Papers.app/Contents/MacOS/papers-cli", target: "papers"

  zap trash: [
    "~/Library/Application Support/io.github.kano5266.capsule-papers",
    "~/Library/Preferences/io.github.kano5266.capsule-papers.plist",
  ]
end
