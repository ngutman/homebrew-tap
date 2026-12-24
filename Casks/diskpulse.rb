cask "diskpulse" do
  version "0.4.1"
  sha256 "d7a24089d78e8127655e247046399f29b4e0c66baf952214c08ec86c3262744c"

  url "https://github.com/ngutman/diskpulse/releases/download/v#{version}/DiskPulse-#{version}-arm64.dmg"
  name "DiskPulse"
  desc "Menu bar monitor for disk usage and file changes"
  homepage "https://github.com/ngutman/diskpulse"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "DiskPulse.app"
end
