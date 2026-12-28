cask "asterism" do
  arch arm: "arm64", intel: "x64"

  version "0.1.24"
  sha256 arm:   "f71b1f21d81431eeb3b1db4b92515a95259a24d9b7b15d872d032c3f707f0d23",
         intel: "38bde2380fc3d2a837d9e30e38ded55ae8850ca97250bf446649c2457de2c054"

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
