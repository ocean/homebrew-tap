class Fm1probe < Formula
  desc "Inspect, check, monitor, simulate and update M-VAVE FM-1 synthesisers"
  homepage "https://github.com/ocean/FM1Kit"
  url "https://github.com/ocean/FM1Kit/archive/refs/tags/0.9.0.tar.gz"
  sha256 "8d81742da51f3fe150dbaa5c3289faf3bf9f99896b03198b3b9f03f962313e08"
  license "MIT"
  head "https://github.com/ocean/FM1Kit.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/ocean/tap"
    manifest_sha256 "daf7b5bbb776045f0042f42a8b27d925c369679286e3623024b728c2b75dbb8d"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "c9c3cfada873c5cd29590d39a06b780b0e724034fb6c71445516ab9173af5d8c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "8e104edc2b4307dbab7163369ee747106962bbc227028eccbc4d23466a9fc08a"
  end

  depends_on xcode: ["16.3", :build]
  depends_on macos: :sonoma

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release", "--product", "fm1probe"
    bin.install ".build/release/fm1probe"
  end

  test do
    assert_match "fm1probe", shell_output("#{bin}/fm1probe --version")
    # A backup of a simulated FM-1 in download mode uses the built-in flash loader and talks to no device.
    system bin/"fm1probe", "flash-backup", testpath/"backup", "--simulated"
    assert_predicate testpath/"backup", :directory?
  end
end
