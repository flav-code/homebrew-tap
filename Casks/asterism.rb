cask "asterism" do
  arch arm: "arm64", intel: "x64"

  version "0.1.19"
  sha256 arm:   "a26d920137ca26cd35a9a779ab3169ff584b0ee4afba27b76d149f4cb5217d3d",
         intel: "e519be3cf6bb4280799f2b6127fdfac2ffbd9ab14d6080d010f6c7c5506b7199"

  url "https://github.com/flav-code/asterism/releases/download/v#{version}/Asterism-#{version}-macos-#{arch}.dmg"
  name "Asterism"
  desc "See every AI coding agent session on your machine at once"
  homepage "https://github.com/flav-code/asterism"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Asterism.app"

  zap trash: "~/Library/Application Support/Asterism"
end
