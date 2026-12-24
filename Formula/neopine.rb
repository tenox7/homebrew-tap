class Neopine < Formula
  desc "Terminal email client that looks and works like Pine and Alpine"
  homepage "https://github.com/tenox7/neopine"
  url "https://github.com/tenox7/neopine/archive/refs/tags/v0.1.15.tar.gz"
  sha256 "30749ffbe018ce357bc377d9664f9f0bc052649c37985ba0f54bfb82ac9bd94d"
  head "https://github.com/tenox7/neopine.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "go" => :build

  def install
    ldflags = "-X github.com/tenox7/neopine/internal/ui.Version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/neopine"
  end

  test do
    assert_match "NeoPine #{version}", shell_output("#{bin}/neopine -version")
  end
end
