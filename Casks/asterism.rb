cask "asterism" do
  arch arm: "arm64", intel: "x64"

  version "0.1.26"
  sha256 arm:   "4c953c97c9691e34d419bb81768b968fb0737eca42438e814cdffe1f9ae4d761",
         intel: "fe537b8036d02c388f57ccfd0a955cf5225964c505860bfc81ce9170bfd3b1dd"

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
