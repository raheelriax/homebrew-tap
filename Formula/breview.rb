class Breview < Formula
  desc "Review GitHub pull requests next to your own coding agent"
  homepage "https://github.com/raheelriax/breview"
  url "https://github.com/raheelriax/breview/releases/download/v0.3.0/breview-0.3.0-arm64.tar.gz"
  sha256 "2b36b0cfc25e2fae30f0bace459af9aed01ef599731201e5729cf930415101e2"
  license "MIT"

  depends_on arch: :arm64
  depends_on "gh"
  depends_on macos: :sequoia
  depends_on "python@3.14"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"run.sh" => "breview"
  end

  def caveats
    <<~TEXT
      To open BReview from Spotlight, run once:
        breview install
    TEXT
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/breview version").strip
  end
end
