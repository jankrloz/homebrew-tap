class Vanguard < Formula
  desc "Interactive vulnerability shield & package update orchestrator"
  homepage "https://jankrloz.github.io/vanguard/"
  version "0.6.2"
  license "MIT"

  depends_on "meta-package-manager"
  depends_on "osv-scanner"
  depends_on "trivy"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jankrloz/vanguard/releases/download/v0.6.2/vanguard_0.6.2_darwin_arm64.tar.gz"
      sha256 "6a9f362fbe0ac3b0d9b113ab38f956176ab9e5a3a93f39294d5c442d9e44bae0"
    else
      url "https://github.com/jankrloz/vanguard/releases/download/v0.6.2/vanguard_0.6.2_darwin_amd64.tar.gz"
      sha256 "975dd84140639417865fb38ecc52439b8a0f753ab28b192e7d15a89ed2403de2"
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
