cask "proof" do
  version "0.2.2"
  sha256 "6e0aa980a31615b915d3acbb7c696c831cf25253698b3becc67b9f979f8dd822"

  url "https://github.com/kano5266/proof/releases/download/v#{version}/Proof.dmg"
  name "Proof"
  desc "PDF reader for LaTeX, with SyncTeX both ways"
  homepage "https://github.com/kano5266/proof"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Proof.app"

  zap trash: [
    "~/Library/Application Support/io.github.kano5266.proof",
    "~/Library/Caches/io.github.kano5266.proof",
    "~/Library/Preferences/io.github.kano5266.proof.plist",
  ]
end
