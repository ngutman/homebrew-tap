cask "signalbar" do
  version "0.2.1"
  sha256 "4b2ebcba740046c704c2a21e3a66355fb2956104880043c173bb9b9e735a62c9"

  url "https://github.com/ngutman/signalbar/releases/download/v#{version}/SignalBar-#{version}.zip"
  name "SignalBar"
  desc "Menu bar monitor for network connectivity and quality"
  homepage "https://github.com/ngutman/signalbar"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SignalBar.app"
end
