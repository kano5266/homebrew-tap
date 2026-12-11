cask "capsule-papers" do
  version "0.1"
  sha256 "04aa899edd1af083471da5599bd74141568b497ce4b569c8515749ab673c61f5"

  url "https://github.com/kano5266/capsule-papers/releases/download/v#{version}/Capsule-Papers.dmg"
  name "Capsule Papers"
  desc "Paper library for LaTeX writers, its papers kept as plain files"
  homepage "https://github.com/kano5266/capsule-papers"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Capsule Papers.app"
  binary "#{appdir}/Capsule Papers.app/Contents/MacOS/papers-cli", target: "papers"

  zap trash: [
    "~/Library/Application Support/io.github.kano5266.capsule-papers",
    "~/Library/Preferences/io.github.kano5266.capsule-papers.plist",
  ]
end
