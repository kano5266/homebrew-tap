cask "capsule-papers" do
  version "0.2.1"
  sha256 "54dfdd5b1fd3fca94425d8312abf80d91c17a928289abf0a6a710ab32da26b81"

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
