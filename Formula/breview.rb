class Breview < Formula
  desc "Review GitHub pull requests next to your own coding agent"
  homepage "https://github.com/raheelriax/breview"
  url "https://github.com/raheelriax/breview/releases/download/v0.2.1/breview-0.2.1-arm64.tar.gz"
  sha256 "d3587f91c23afd0e897885eb516bd7f0c26a1653d7f6b10ccf7412da9a4e4481"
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
