cask "diskpulse" do
  version "0.4.2"
  sha256 "d9677b9c8307221e684787de2cccf4b7711de881f44393c6ab9c1931f3957b36"

  url "https://github.com/ngutman/diskpulse/releases/download/v#{version}/DiskPulse-#{version}-arm64.dmg"
  name "DiskPulse"
  desc "Menu bar monitor for disk usage and file changes"
  homepage "https://github.com/ngutman/diskpulse"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "DiskPulse.app"
end
