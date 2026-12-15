class Librarian < Formula
  desc "Rust GAPIC client generator (googleapis/librarian)"
  homepage "https://github.com/the-protobuf-project/gapic"
  license "Apache-2.0"
  version "0.58.0"

  on_macos do
    on_arm do
      url "https://github.com/the-protobuf-project/gapic/releases/download/rs-v0.58.0/librarian_0.58.0_darwin_arm64.tar.gz"
      sha256 "ac7a7fe6f288dc83508eae135a154b4e36c0dd1238f813257d8b735df44e414f"
    end
    on_intel do
      url "https://github.com/the-protobuf-project/gapic/releases/download/rs-v0.58.0/librarian_0.58.0_darwin_amd64.tar.gz"
      sha256 "2a545a0bd51230fff3522b5afef1c2299d8b907aa31eac094ce79209af50e2f5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/the-protobuf-project/gapic/releases/download/rs-v0.58.0/librarian_0.58.0_linux_arm64.tar.gz"
      sha256 "dab2585d02221ae6ca96b36723a1681fa9b1a98dd66cf29b5bf679ba8bbad8c1"
    end
    on_intel do
      url "https://github.com/the-protobuf-project/gapic/releases/download/rs-v0.58.0/librarian_0.58.0_linux_amd64.tar.gz"
      sha256 "be10636ce47a359aaa903d7ee8cca6eda7d3db68a0802f02714ba1fc987574d4"
    end
  end

  def install
    bin.install "librarian"
  end

  test do
    assert_predicate bin/"librarian", :executable?
  end
end
