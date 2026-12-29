cask "asterism" do
  arch arm: "arm64", intel: "x64"

  version "0.1.25"
  sha256 arm:   "dfa861eb5185c2a04747da12e6ace1592e9b33c6e57b9f24f7a45100ef7d662d",
         intel: "d46a78ad6bbc665d93ddc1a6676b47e8817bc8100e94dbe049f857cb67bb293f"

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
