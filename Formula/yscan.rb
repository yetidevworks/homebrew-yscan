class Yscan < Formula
  desc "TUI-first network scanner with ARP, mDNS, SSDP, and hostname discovery"
  homepage "https://github.com/yetidevworks/yscan"
  license "MIT"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/yetidevworks/yscan/releases/download/v0.1.0/yscan-darwin-aarch64.tar.gz"
      sha256 "c7a284ce16283ac35efa9dd21ade009e350486742d6a8c61229e49db7e6b9da3"
    end
    on_intel do
      url "https://github.com/yetidevworks/yscan/releases/download/v0.1.0/yscan-darwin-x86_64.tar.gz"
      sha256 "e9f79cc7a7e788b34bc02a3ec254e96d38fa613506baa897c44f97489585e082"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yetidevworks/yscan/releases/download/v0.1.0/yscan-linux-x86_64.tar.gz"
      sha256 "99f02cd42e66b3b61adbf35a1667b8b7755845108421c7a89dd781361cef82dd"
    end
    on_arm do
      url "https://github.com/yetidevworks/yscan/releases/download/v0.1.0/yscan-linux-aarch64.tar.gz"
      sha256 "2ed3ffad5bdb5bb2a293515f7835ef293ba77d6c8ed9220fe9d56927a0a728ef"
    end
  end

  def install
    bin.install "yscan"
  end

  test do
    assert_match "yscan", shell_output("#{bin}/yscan --version")
  end
end
