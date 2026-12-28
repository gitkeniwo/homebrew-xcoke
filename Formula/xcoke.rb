class Xcoke < Formula
  desc "Keep free-account sideloaded iOS apps from expiring"
  homepage "https://github.com/gitkeniwo/homebrew-xcoke"
  url "https://github.com/gitkeniwo/homebrew-xcoke/releases/download/v0.1.0/xcoke-cli-0.1.0-arm64.tar.gz"
  sha256 "6ce6121cd86e25339a1873e2b17bae5d1f2afa0686064ff1b5737681571746a9"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "xcoke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xcoke --version")
  end
end
