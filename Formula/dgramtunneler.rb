class Dgramtunneler < Formula
  desc "Forward UDP multicast datagrams through a TCP tunnel"
  homepage "https://github.com/MarkoPaul0/DatagramTunneler"
  url "https://github.com/MarkoPaul0/DatagramTunneler/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "d978c7f2ee5a5c105f0a824a520024b5fe3f33514f77f61acafb9447bd46fe7c"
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
