class Esq < Formula
  desc "Query Elasticsearch and OpenSearch clusters"
  homepage "https://github.com/ngutman/esq"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ngutman/esq/releases/download/v#{version}/esq_#{version}_darwin_arm64.tar.gz"
      sha256 "f28ee9666909fcd88b66704472f3a9800bb273df32d9cd4991b8ba398052f940"
    end

    on_intel do
      url "https://github.com/ngutman/esq/releases/download/v#{version}/esq_#{version}_darwin_amd64.tar.gz"
      sha256 "7384ad4ab52485fcf529a27d46afe382447aa141126cfa9bcc9055d7fcc2ad72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ngutman/esq/releases/download/v#{version}/esq_#{version}_linux_arm64.tar.gz"
      sha256 "90c9aea6a814c29bade68fc50188385a7793798195036f08ad8567faf7cacafe"
    end

    on_intel do
      url "https://github.com/ngutman/esq/releases/download/v#{version}/esq_#{version}_linux_amd64.tar.gz"
      sha256 "f0648901946dfb31b2f23e7c3041e3590bba39056e5e4e806e7c9af03ec1256e"
    end
  end

  def install
    bin.install "esq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/esq version")
  end
end
