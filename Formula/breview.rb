class Breview < Formula
  desc "Review GitHub pull requests next to your own coding agent"
  homepage "https://github.com/raheelriax/breview"
  url "https://github.com/raheelriax/breview/releases/download/v0.4.0/breview-0.4.0-arm64.tar.gz"
  sha256 "67f02e308f2d1ad2d820957efb59fcb510e8162706ef933106b17a800d725ca3"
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
