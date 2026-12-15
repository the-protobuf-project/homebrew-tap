class ProtocGenTypescriptGapic < Formula
  desc "GAPIC protoc plugin for TypeScript/Node (protoc-gen-typescript_gapic)"
  homepage "https://github.com/the-protobuf-project/gapic"
  url "https://github.com/the-protobuf-project/gapic/releases/download/ts-v5.8.0/protoc-gen-typescript_gapic_5.8.0.tar.gz"
  sha256 "e42a469114f2771481558e9c3160688d451000e58fc775424a2470d2f65ba768"
  license "Apache-2.0"
  version "5.8.0"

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
