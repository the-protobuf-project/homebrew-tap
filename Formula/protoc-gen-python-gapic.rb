class ProtocGenPythonGapic < Formula
  desc "GAPIC protoc plugin for Python (protoc-gen-python_gapic)"
  homepage "https://github.com/the-protobuf-project/gapic"
  url "https://github.com/the-protobuf-project/gapic/releases/download/py-v1.44.2/gapic_generator-1.44.2.tar.gz"
  sha256 "a15f28f1daf327447a8bd6373c72a47992891fb002f994ed5a7533b6bdf198fb"
  license "Apache-2.0"

  depends_on "python@3.12"

  # Prebuilt wheels such as libcst ship extension modules with an @rpath
  # dylib ID and no header padding, so rewriting the ID fails the install.
  # Python loads them by path, so keep the @rpath IDs as they are.
  preserve_rpath

  def install
    # Homebrew's virtualenv_create builds the venv --without-pip, so there is
    # no libexec/bin/pip. Create a venv with pip, then install the published
    # sdist (unpacked in buildpath); its dependencies resolve from PyPI.
    system formula_opt_bin("python@3.12")/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "install", "--no-cache-dir", buildpath
    bin.install_symlink libexec/"bin/protoc-gen-python_gapic"
  end

  test do
    # Importing the generator pulls in every runtime dependency, so a broken
    # or incomplete venv fails here rather than on the first protoc run.
    system libexec/"bin/python", "-c", "import gapic.cli.generate"
    assert_match "Usage", shell_output("#{bin}/protoc-gen-python_gapic --help")
  end
end
