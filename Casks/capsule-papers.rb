cask "capsule-papers" do
  version "0.2.2"
  sha256 "559b54b850718205a0ba6f047eec9f5a71ce25c89dc6502132de6f02a6602b0a"

  url "https://github.com/kano5266/capsule-papers/releases/download/v#{version}/Capsule-Papers.dmg"
  name "Capsule Papers"
  desc "Paper library for LaTeX writers, its papers kept as plain files"
  homepage "https://github.com/kano5266/capsule-papers"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Capsule Papers.app"
  binary "#{appdir}/Capsule Papers.app/Contents/MacOS/papers-cli", target: "papers"

  zap trash: [
    "~/Library/Application Support/io.github.kano5266.capsule-papers",
    "~/Library/Caches/io.github.kano5266.capsule-papers",
    "~/Library/Preferences/io.github.kano5266.capsule-papers.plist",
  ]
end
