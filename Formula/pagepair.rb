# The formula for kano5266/tap, filled in by release.sh: uv installs from the list of packages
# with their checksums, with a Python of its own.
class Pagepair < Formula
  desc "Translate a paper's PDF with its layout kept"
  homepage "https://github.com/kano5266/pagepair"
  url "https://github.com/kano5266/pagepair/releases/download/v0.8.0/pagepair-0.8.0.txt"
  sha256 "dfe5aec1142b556491626f736a54b472f82b8dac30f243a87ecb0411096322fc"
  license "AGPL-3.0-only"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  # a wheel's library has no room for the longer ID that Homebrew would give it
  preserve_rpath

  resource "uv" do
    url "https://github.com/astral-sh/uv/releases/download/0.14.0/uv-aarch64-apple-darwin.tar.gz"
    sha256 "9f29a3f22aff771cb5695eb5e3f77e359177e6d09ea0278b0aa3928ec6b63fb1"
  end

  def install
    resource("uv").stage(buildpath/"uv")
    ENV["UV_NO_CONFIG"] = "1"
    ENV["UV_CACHE_DIR"] = buildpath/"cache"
    ENV["UV_PYTHON_PREFERENCE"] = "only-managed"
    ENV["UV_PYTHON_INSTALL_DIR"] = libexec/"python"
    ENV["UV_PYTHON_INSTALL_BIN"] = "0"
    uv = buildpath/"uv/uv"
    system uv, "venv", "--python", "3.12.16", libexec/"venv"
    system uv, "pip", "sync", "--python", libexec/"venv/bin/python", "--require-hashes", "pagepair-#{version}.txt"
    bin.install_symlink libexec/"venv/bin/pagepair"
  end

  def caveats
    <<~EOS
      The layout model and the fonts, 350 MB, are fetched into ~/.cache/babeldoc with the first paper, or now by:
        pagepair --warmup
    EOS
  end

  test do
    assert_equal "3", shell_output("#{bin}/pagepair --protocol-version").strip
  end
end
