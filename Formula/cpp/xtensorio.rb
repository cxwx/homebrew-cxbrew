# cspell:disable
class Xtensorio < Formula
  desc "C++ library for reading/writing xtensor data formats"
  homepage "https://github.com/xtensor-stack/xtensor-io"
  url "https://github.com/xtensor-stack/xtensor-io/archive/refs/tags/0.16.0.tar.gz"
  sha256 "30dafd248128130537c8170894322dfcef234ed1f5c583fbea346d76e1901338"
  head "https://github.com/xtensor-stack/xtensor-io.git", branch: "master"

  depends_on "cmake" => :build
  depends_on "filesystem"
  depends_on "libsndfile"
  depends_on "openimageio"
  depends_on "xtensor"

  def install
    system "cmake", ".", "-B", "builddir", "-DCMAKE_INSTALL_PREFIX=#{prefix}", "-DHAVE_OIIO=ON", "-DHAVE_SndFile=ON",
"-DHAVE_ZLIB=ON"
    system "cmake", "--build", "builddir"
    system "cmake", "--install", "builddir"
  end

  test do
    system "true"
  end
end
