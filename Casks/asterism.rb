cask "asterism" do
  arch arm: "arm64", intel: "x64"

  version "0.1.22"
  sha256 arm:   "ed8024ad8b40da7dbb96f64d05862e65246e44cd89e8caf39fd7af14f189f344",
         intel: "cc9349238d9a479755399b682055f0d1d8a4c7ddbc840cb165f398d90c1a097a"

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
