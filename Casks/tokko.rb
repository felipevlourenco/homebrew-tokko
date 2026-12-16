cask "tokko" do
  version "0.3.1"
  sha256 "033fc9be40975ff1ad59867e17297cb9fc8c6f3216c996217a68b4f1a6b8ea17"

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
