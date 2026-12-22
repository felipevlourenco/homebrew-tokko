cask "tokko" do
  version "0.4.0"
  sha256 "e8b9e6c0a07e14f7a1b88562f92e92732ebf98460b087dede6b1b16a29836a3f"

  url "https://github.com/felipevlourenco/tokko/releases/download/v#{version}/Tokko-#{version}.zip"
  name "Tokko"
  desc "Menu bar app showing how much of your AI coding agents' rate limits is left"
  homepage "https://github.com/felipevlourenco/tokko"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Tokko.app"

  zap trash: "~/Library/Application Support/Tokko"
end
