class Vanguard < Formula
  desc "Interactive vulnerability shield & package update orchestrator"
  homepage "https://jankrloz.github.io/vanguard/"
  version "0.6.0"
  license "MIT"

  depends_on "meta-package-manager"
  depends_on "osv-scanner"
  depends_on "trivy"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jankrloz/vanguard/releases/download/v0.6.0/vanguard_0.6.0_darwin_arm64.tar.gz"
      sha256 "6ac2266a264823336c39ba40cf1d8ee92d2048c2ccf6d431942dfcce4ed5ba28"
    else
      url "https://github.com/jankrloz/vanguard/releases/download/v0.6.0/vanguard_0.6.0_darwin_amd64.tar.gz"
      sha256 "410b5c65edb9d8a5c39c0cd3bc220f77ab998aae4133d39c7406f712369d2482"
    end
  end

  def install
    bin.install "vanguard"
    bin.install_symlink "vanguard" => "vg"
    bin.install_symlink "vanguard" => "up"
  end

  test do
    assert_match "Vanguard", shell_output("#{bin}/vanguard --help 2>&1", 2)
  end
end
