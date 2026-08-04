class Yscan < Formula
  desc "TUI-first network scanner with ARP, mDNS, SSDP, and hostname discovery"
  homepage "https://github.com/yetidevworks/yscan"
  license "Apache-2.0"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/yetidevworks/yscan/releases/download/0.1.1/yscan-darwin-aarch64.tar.gz"
      sha256 "7122e4b4710bdc7cf1fc83821f79020cee2d3ce5a2c5e62c469d656d661bb83d"
    end
    on_intel do
      url "https://github.com/yetidevworks/yscan/releases/download/0.1.1/yscan-darwin-x86_64.tar.gz"
      sha256 "f1ea487a3ebc231bfa588cba91be26370c8d117b1aec0ac874baa56cb632c309"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yetidevworks/yscan/releases/download/0.1.1/yscan-linux-x86_64.tar.gz"
      sha256 "847a35b6c6d2089e2be0cf734da9cd84bdf2c8bd4854370c0d2f5a2780e71ba2"
    end
    on_arm do
      url "https://github.com/yetidevworks/yscan/releases/download/0.1.1/yscan-linux-aarch64.tar.gz"
      sha256 "d55977f26e5fffaec1b269d66eae8c23a3a96138a650afba33dc124bb124cfda"
    end
  end

  def install
    bin.install "yscan"
  end

  test do
    assert_match "yscan", shell_output("#{bin}/yscan --version")
  end
end
