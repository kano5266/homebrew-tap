cask "proof" do
  version "0.2.1"
  sha256 "6cc9ed40983c859054785bdd93108ab1b06bb1cf4bef664b09463532ee47fe85"

  url "https://github.com/kano5266/proof/releases/download/v#{version}/Proof.dmg"
  name "Proof"
  desc "PDF reader for LaTeX, with SyncTeX both ways"
  homepage "https://github.com/kano5266/proof"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Proof.app"

  zap trash: [
    "~/Library/Application Support/io.github.kano5266.proof",
    "~/Library/Preferences/io.github.kano5266.proof.plist",
  ]
end
