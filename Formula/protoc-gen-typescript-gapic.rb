class ProtocGenTypescriptGapic < Formula
  desc "GAPIC protoc plugin for TypeScript/Node (protoc-gen-typescript_gapic)"
  homepage "https://github.com/the-protobuf-project/gapic"
  url "https://github.com/the-protobuf-project/gapic/releases/download/ts-v5.7.3/protoc-gen-typescript_gapic_5.7.3.tar.gz"
  sha256 "c987d73047831b9b1c0e64e7eb16df1d3ab6a0406363a04b0b08af2e2b9e388d"
  license "Apache-2.0"
  version "5.7.3"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"protoc-gen-typescript_gapic").write <<~SH
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/core/generator/gapic-generator-typescript/build/typescript/src/protoc-plugin.js" "$@"
    SH
  end

  test do
    assert_predicate bin/"protoc-gen-typescript_gapic", :executable?
    # Loading the templater fails if a runtime dependency is missing.
    system Formula["node"].opt_bin/"node", "--input-type=module", "-e",
           "await import('#{libexec}/core/generator/gapic-generator-typescript/build/typescript/src/templater.js')"
  end
end
