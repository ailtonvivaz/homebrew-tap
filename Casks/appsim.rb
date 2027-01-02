cask "appsim" do
  version "0.1.1"
  sha256 "dd9f1e8012e24039e8a6716dece39e47d5d924e435de464e73ea7d9c3ecb4ec6"

  url "https://github.com/ailtonvivaz/appsim/releases/download/v#{version}/appsim-#{version}-arm64.dmg"
  name "appsim"
  desc "Run and test iOS Simulator apps on Apple silicon"
  homepage "https://github.com/ailtonvivaz/appsim"

  depends_on arch: :arm64

  binary "appsim/bin/appsim"
  binary "appsim/bin/appsim-viewer"
end
