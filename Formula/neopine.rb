class Neopine < Formula
  desc "Terminal email client that looks and works like Pine and Alpine"
  homepage "https://github.com/tenox7/neopine"
  url "https://github.com/tenox7/neopine/archive/refs/tags/v0.1.17.tar.gz"
  sha256 "512878aab7be9391ebb373fee5a18c6c4cdb4eb373888fe29e4c6497e7a6169e"
  license "Apache-2.0"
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
