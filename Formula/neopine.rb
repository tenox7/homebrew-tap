class Neopine < Formula
  desc "Terminal email client that looks and works like Pine and Alpine"
  homepage "https://github.com/tenox7/neopine"
  url "https://github.com/tenox7/neopine/archive/refs/tags/v0.1.16.tar.gz"
  sha256 "cc3f2c19f55a704fd566bc83cde2455855eb1c5784fb1ef4caa91446761c10cb"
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
