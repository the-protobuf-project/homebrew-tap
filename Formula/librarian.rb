class Librarian < Formula
  desc "Rust GAPIC client generator (googleapis/librarian)"
  homepage "https://github.com/the-protobuf-project/gapic"
  license "Apache-2.0"
  version "0.55.0"

  on_macos do
    on_arm do
      url "https://github.com/the-protobuf-project/gapic/releases/download/rs-v0.55.0/librarian_0.55.0_darwin_arm64.tar.gz"
      sha256 "26908567ff53f74d7fc36756fb0b2c401972d984e8160eedb4df89bc07468583"
    end
    on_intel do
      url "https://github.com/the-protobuf-project/gapic/releases/download/rs-v0.55.0/librarian_0.55.0_darwin_amd64.tar.gz"
      sha256 "ea5f6858cb3598221336adebaaec6b28fc3e582d0daebb8b603bbc5d6ea488df"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/the-protobuf-project/gapic/releases/download/rs-v0.55.0/librarian_0.55.0_linux_arm64.tar.gz"
      sha256 "7b0537191240ec811fbd99ae2fd36dee4e8859a6ecbf0c0b8ee63699e3c76800"
    end
    on_intel do
      url "https://github.com/the-protobuf-project/gapic/releases/download/rs-v0.55.0/librarian_0.55.0_linux_amd64.tar.gz"
      sha256 "59a4e688a34f10ff932e8800e30bffadfffb87894fa170dde221a4bf61b113c8"
    end
  end

  def install
    bin.install "librarian"
  end

  test do
    assert_predicate bin/"librarian", :executable?
  end
end
