class SherpaOnnx < Formula
  desc "Speech-to-text, text-to-speech, speaker diarization using onnxruntime"
  homepage "https://github.com/k2-fsa/sherpa-onnx"
  url "https://github.com/k2-fsa/sherpa-onnx/archive/refs/tags/v2.0.1.tar.gz"
  sha256 "24ecc0fccf6344c2556e7c229c849e9f61bf9456b915615197d85f35e3f177e7"
  head "https://github.com/k2-fsa/sherpa-onnx.git", branch: "master"

  depends_on "cmake" => [:build, :test]
  depends_on "onnxruntime"

  # Vendored FetchContent deps. Provided as resources and copied into the
  # source tree so CMake picks them up from its local pre-download locations
  # instead of fetching from GitHub at build time.
  resource "kaldi-native-fbank" do
    url "https://github.com/csukuangfj/kaldi-native-fbank/archive/refs/tags/v1.22.4.tar.gz"
    sha256 "257fea639585ca6ee00860493bb9d7ab32488b8a5407ffe434c1f361ea545fae"
  end

  resource "utf8proc" do
    url "https://github.com/JuliaStrings/utf8proc/archive/refs/tags/v2.12.0.tar.gz"
    sha256 "f564011d38b2888d583d510b08e69ffa15aa117155db1b9b49ef1dfe1fa25111"
  end

  resource "kaldi-decoder" do
    url "https://github.com/k2-fsa/kaldi-decoder/archive/refs/tags/v0.3.0.tar.gz"
    sha256 "b9f34cfb4fd3b1344100eead79ef4d37aa15962274b9e3056de345021f76a1b0"
  end

  resource "simple-sentencepiece" do
    url "https://github.com/pkufool/simple-sentencepiece/archive/refs/tags/v0.7.tar.gz"
    sha256 "1748a822060a35baa9f6609f84efc8eb54dc0e74b9ece3d82367b7119fdc75af"
  end

  resource "portaudio" do
    url "http://files.portaudio.com/archives/pa_stable_v190700_20210406.tgz"
    sha256 "47efbf42c77c19a05d22e627d42873e991ec0c1357219c0d74ce6a2948cb2def"
  end

  resource "websocketpp" do
    url "https://github.com/zaphoyd/websocketpp/archive/b9aeec6eaf3d5610503439b4fae3581d9aff08e8.zip"
    sha256 "1385135ede8191a7fbef9ec8099e3c5a673d48df0c143958216cd1690567f583"
  end

  resource "asio" do
    url "https://github.com/chriskohlhoff/asio/archive/refs/tags/asio-1-24-0.tar.gz"
    sha256 "cbcaaba0f66722787b1a7c33afe1befb3a012b5af3ad7da7ff0f6b8c9b7a8a5b"
  end

  resource "json" do
    url "https://github.com/nlohmann/json/archive/refs/tags/v3.12.0.tar.gz"
    sha256 "4b92eb0c06d10683f7447ce9406cb97cd4b453be18d7279320f7b2f025c10187"
  end

  def install
    ENV["SHERPA_ONNXRUNTIME_INCLUDE_DIR"] = Formula["onnxruntime"].opt_include/"onnxruntime"
    ENV["SHERPA_ONNXRUNTIME_LIB_DIR"] = Formula["onnxruntime"].opt_lib

    # Place the tarballs where sherpa-onnx's cmake/*.cmake files look for them
    # (${CMAKE_SOURCE_DIR}/<name>-<ver>.tar.gz).
    {
      "kaldi-native-fbank" => "kaldi-native-fbank-1.22.4.tar.gz",
      "utf8proc"           => "utf8proc-2.12.0.tar.gz",
      "kaldi-decoder"      => "kaldi-decoder-0.3.0.tar.gz",
      "simple-sentencepiece" => "simple-sentencepiece-0.7.tar.gz",
      "portaudio"          => "pa_stable_v190700_20210406.tgz",
      "websocketpp"        => "websocketpp-b9aeec6eaf3d5610503439b4fae3581d9aff08e8.zip",
      "asio"               => "asio-asio-1-24-0.tar.gz",
      "json"               => "json-3.12.0.tar.gz",
    }.each { |name, f| cp resource(name).fetch, buildpath/f }

    args = std_cmake_args + %w[
      -DBUILD_SHARED_LIBS=ON
      -DSHERPA_ONNX_ENABLE_PYTHON=OFF
      -DSHERPA_ONNX_ENABLE_TESTS=OFF
      -DSHERPA_ONNX_ENABLE_CHECK=OFF
      # hclust-cpp uses FetchContent_MakeAvailable, which Homebrew refuses;
      # it is only needed for speaker diarization.
      -DSHERPA_ONNX_ENABLE_SPEAKER_DIARIZATION=OFF
    ]
    system "cmake", "-S", ".", "-B", "build", *args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    system "#{bin}/sherpa-onnx", "--help"
  end
end
