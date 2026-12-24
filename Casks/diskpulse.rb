cask "diskpulse" do
  version "0.4.0"
  sha256 "27dccb29b6d27de428c81d1b59ab66f9519d7e0bfa29a5a2508c0a14cf387c71"

  url "https://github.com/ngutman/diskpulse/releases/download/v#{version}/DiskPulse-#{version}-arm64.dmg"
  name "DiskPulse"
  desc "Menu bar monitor for disk usage and file changes"
  homepage "https://github.com/ngutman/diskpulse"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "DiskPulse.app"
end
