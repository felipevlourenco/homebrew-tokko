cask "tokko" do
  version "0.1.2"
  sha256 "7633770f3438275e1cd62b0bdab13c9ce26898b58e8bc156aa8ab353f0e7bc48"

  url "https://github.com/felipevlourenco/tokko/releases/download/v#{version}/Tokko-#{version}.zip"
  name "Tokko"
  desc "Menu bar app showing how much of your AI coding agents' rate limits is left"
  homepage "https://github.com/felipevlourenco/tokko"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Tokko.app"

  zap trash: "~/Library/Application Support/Tokko"
end
