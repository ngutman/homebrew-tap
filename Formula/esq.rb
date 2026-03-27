class Esq < Formula
  desc "Generic CLI for querying Elasticsearch/OpenSearch-compatible stacks"
  homepage "https://github.com/ngutman/esq"
  url "https://github.com/ngutman/esq/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ab755b55ba02f0b8247f6a867bb7f8c16e08ea309d37a7e80f9400b63b981124"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = [
      "-s", "-w",
      "-X", "github.com/ngutman/esq/internal/cmd.version=v#{version}"
    ]

    system "go", "build", *std_go_args(ldflags:, output: bin/"esq"), "./cmd/esq"
  end

  test do
    output = shell_output("#{bin}/esq version --json")
    assert_match version.to_s, output
  end
end
