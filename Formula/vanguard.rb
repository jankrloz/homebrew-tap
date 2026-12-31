class Vanguard < Formula
  desc "Interactive vulnerability shield & package update orchestrator"
  homepage "https://jankrloz.github.io/vanguard/"
  version "0.7.0"
  license "MIT"

  depends_on "meta-package-manager"
  depends_on "osv-scanner"
  depends_on "trivy"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jankrloz/vanguard/releases/download/v0.7.0/vanguard_0.7.0_darwin_arm64.tar.gz"
      sha256 "e058f92bcacb63598bf58b73d2336a9de595f102f99cd7aaeeaad781a0c54327"
    else
      url "https://github.com/jankrloz/vanguard/releases/download/v0.7.0/vanguard_0.7.0_darwin_amd64.tar.gz"
      sha256 "5bd7fd447cde60625f9ed04b9941d033318b097131c0ddd1b2b703378ca39152"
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
