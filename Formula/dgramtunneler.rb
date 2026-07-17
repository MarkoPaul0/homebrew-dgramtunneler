class Dgramtunneler < Formula
  desc "Forward UDP multicast datagrams through a TCP tunnel"
  homepage "https://github.com/MarkoPaul0/DatagramTunneler"
  url "https://github.com/MarkoPaul0/DatagramTunneler/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "821c1d0b9d3ac18e5a7fc3778c4703aad17f7d2a756552f0b87a028405194255"
  license "GPL-3.0-only"

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dgramtunneler --version")
  end
end
