class Vanguard < Formula
  desc "Interactive vulnerability shield & package update orchestrator"
  homepage "https://jankrloz.github.io/vanguard/"
  version "0.6.1"
  license "MIT"

  depends_on "meta-package-manager"
  depends_on "osv-scanner"
  depends_on "trivy"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jankrloz/vanguard/releases/download/v0.6.1/vanguard_0.6.1_darwin_arm64.tar.gz"
      sha256 "30b80825dae73e8001c6d986fceca3f6e0b7f955a8357d9f0b9eedc568feec0c"
    else
      url "https://github.com/jankrloz/vanguard/releases/download/v0.6.1/vanguard_0.6.1_darwin_amd64.tar.gz"
      sha256 "4d7932772906bc927cf1eefdda3d1fb648b45bc64752a2f64e3a10c5aae6e873"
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
