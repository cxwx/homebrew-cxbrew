class Enum < Formula
  desc "C++ compile-time enum to string, iteration, in a single header file"
  homepage "https://github.com/aantron/better-enums"
  url "https://github.com/aantron/better-enums/archive/refs/tags/1.0.0.tar.gz"
  sha256 "a5e892d10c17e2a99b72d9147e5d4d4efbf49d1c43c8db6359b91b935ef02cb0"
  head "https://github.com/aantron/better-enums.git", branch: "master"

  def install
    include.install "enum.h"
  end

  test do
    assert_path_exists include/"enum.h"
  end
end
