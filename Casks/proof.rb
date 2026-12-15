cask "proof" do
  version "0.2"
  sha256 "02f942e7351edf4cd3c21bc364910a386659bc6a23f5ff79c1b7c3860fef3dd1"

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
