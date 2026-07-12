class Dgramtunneler < Formula
  desc "Forward UDP multicast datagrams through a TCP tunnel"
  homepage "https://github.com/MarkoPaul0/DatagramTunneler"
  url "https://github.com/MarkoPaul0/DatagramTunneler/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "be9ed651f712f8fd8abc19dc7eadf94b079a3c9cf8de9f0f228de4727e7897c6"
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
