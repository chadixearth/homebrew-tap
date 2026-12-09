class Gorus < Formula
  desc "Fast local long-term memory for AI coding agents (MCP server + CLI)"
  homepage "https://chadixearth.github.io/gorus/"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/chadixearth/gorus/releases/download/v0.2.0/gorus_0.2.0_darwin_arm64.tar.gz"
      sha256 "e4d48c1fcef1b84c2095809d3130f676367275ea1be1809572267305cab21006"
    else
      url "https://github.com/chadixearth/gorus/releases/download/v0.2.0/gorus_0.2.0_darwin_amd64.tar.gz"
      sha256 "a02254c4f462466f3f17db63032aa4c82127230a6e1bf676318a722f36bea47f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/chadixearth/gorus/releases/download/v0.2.0/gorus_0.2.0_linux_arm64.tar.gz"
      sha256 "eb5faf3aebb8487b5585410b19b03927934df7120ba650881c57e897d80bdd5c"
    else
      url "https://github.com/chadixearth/gorus/releases/download/v0.2.0/gorus_0.2.0_linux_amd64.tar.gz"
      sha256 "f0cd4d4e9535d695bd7af83a66e206815b1f3831bf99dd715de266ea52d5c54b"
    end
  end

  def install
    bin.install "gorus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gorus version")
  end
end
