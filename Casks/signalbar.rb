cask "signalbar" do
  version "0.3.0"
  sha256 "893d3581b8f9a57368a5a9806a58b56b86bf6b05a058773a84c8f4cba7d0dd7d"

  url "https://github.com/ngutman/signalbar/releases/download/v#{version}/SignalBar-#{version}.zip"
  name "SignalBar"
  desc "Menu bar monitor for network connectivity and quality"
  homepage "https://github.com/ngutman/signalbar"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SignalBar.app"
end
