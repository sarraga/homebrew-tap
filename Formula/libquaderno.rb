class Libquaderno < Formula
  desc "C11/C++17 library and CLI (qd) for Fujitsu QUADERNO tablets"
  homepage "https://github.com/sarraga/libquaderno"
  url "https://github.com/sarraga/libquaderno/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "775e7cb18f7ee8de7bb1562b425511844df397551d8e12f519aff192a0cb8d8b"
  license "GPL-3.0-or-later"
  head "https://github.com/sarraga/libquaderno.git", branch: "main"

  depends_on "cmake" => :build
  depends_on "pkgconf" => :build
  depends_on "openssl@3"
  depends_on "yyjson"

  def install
    args = %W[
      -DBUILD_SHARED_LIBS=ON
      -DQUADERNO_USE_SYSTEM_YYJSON=ON
      -DQUADERNO_BUILD_TESTS=OFF
      -DOPENSSL_ROOT_DIR=#{formula_opt_prefix("openssl@3")}
      -DCMAKE_INSTALL_RPATH=#{rpath}
    ]
    args << "-DCMAKE_INSTALL_NAME_DIR=#{opt_lib}" if OS.mac?
    system "cmake", "-S", ".", "-B", "build", *args, *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match "qd #{version}", shell_output("#{bin}/qd --version")

    (testpath/"test.c").write <<~C
      #include <quaderno.h>
      #include <stdio.h>
      int main(void) {
        char ip[64];
        if (quaderno_ipv6_from_serial("850000302014492", ip, sizeof(ip)) != 0)
          return 1;
        printf("%s\\n", ip);
        return 0;
      }
    C
    system ENV.cc, "test.c", "-I#{include}", "-L#{lib}", "-lquaderno", "-o", "test"
    assert_equal "fe80::00e3:87ff:fe38:c266\n", shell_output("./test")
  end
end
