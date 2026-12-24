class Zencli < Formula
  desc "Manage Zendesk tickets from the command-line"
  homepage "https://github.com/ngutman/zencli"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ngutman/zencli/releases/download/v#{version}/zencli_#{version}_darwin_arm64.tar.gz"
      sha256 "e206637f3a2be1765edd773119b31b396b997bcd3d444cb930ef81882675ea2f"
    end

    on_intel do
      url "https://github.com/ngutman/zencli/releases/download/v#{version}/zencli_#{version}_darwin_amd64.tar.gz"
      sha256 "a0242995228b6c1c9bc202bbb8920adcaf769d3a797a254dbdeccc9f1916444a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ngutman/zencli/releases/download/v#{version}/zencli_#{version}_linux_arm64.tar.gz"
      sha256 "93e9fb5e75f513b3117649cddedc51c645a306e0db337e5b91d020a6825de523"
    end

    on_intel do
      url "https://github.com/ngutman/zencli/releases/download/v#{version}/zencli_#{version}_linux_amd64.tar.gz"
      sha256 "6b4674866583da4c1e4cb7440902736c6649c43395caae0ce4df2cfa41d6602e"
    end
  end

  def install
    bin.install "zen"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zen version")
  end
end
