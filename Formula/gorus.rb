class Gorus < Formula
  desc "Fast local long-term memory for AI coding agents (MCP server + CLI)"
  homepage "https://chadixearth.github.io/gorus/"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/chadixearth/gorus/releases/download/v0.1.2/gorus_0.1.2_darwin_arm64.tar.gz"
      sha256 "8e9dae3ed2d018f5ec7d1aa73e08dfd81332b4cf7473b26e1ffcc3e852ea24b5"
    else
      url "https://github.com/chadixearth/gorus/releases/download/v0.1.2/gorus_0.1.2_darwin_amd64.tar.gz"
      sha256 "4277a4f55af78f00d392800ee22c8e517996835b941847a454bc9a74709f7a2b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/chadixearth/gorus/releases/download/v0.1.2/gorus_0.1.2_linux_arm64.tar.gz"
      sha256 "49dcba8b1ab4025447f59e58fa25552e8381992b1311a486826533c97c11e504"
    else
      url "https://github.com/chadixearth/gorus/releases/download/v0.1.2/gorus_0.1.2_linux_amd64.tar.gz"
      sha256 "907cbc6b543507c24366924db19ef9074f63b408097819a66a58893f0895f526"
    end
  end

  def install
    bin.install "gorus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gorus version")
  end
end
