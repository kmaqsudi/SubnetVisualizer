# Homebrew formula for the Visual Subnet Calculator.
#
# This repo doubles as its own tap:
#   brew tap kmaqsudi/subnetvisualizer https://github.com/kmaqsudi/SubnetVisualizer
#   brew install --HEAD subnetviz
#
# Once a release is tagged, add `url` + `sha256` for that tag's tarball so
# `--HEAD` is no longer needed.
class Subnetviz < Formula
  desc "Interactive visual subnet calculator (divide/join subnets in your browser)"
  homepage "https://github.com/kmaqsudi/SubnetVisualizer"
  license "MIT"
  head "https://github.com/kmaqsudi/SubnetVisualizer.git", branch: "main"

  def install
    libexec.install "subnetviz", "subnets.html", "img", "Dockerfile", ".dockerignore"
    bin.install_symlink libexec/"subnetviz"
  end

  test do
    assert_match "subnetviz", shell_output("#{bin}/subnetviz --version")
    url = shell_output("#{bin}/subnetviz 10.0.0.0/16 --split 18 --no-open")
    assert_match "network=10.0.0.0&mask=16&division=7.31", url
    assert_path_exists libexec/"subnets.html"
  end
end
