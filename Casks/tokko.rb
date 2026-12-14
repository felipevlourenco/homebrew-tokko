cask "tokko" do
  version "0.3.0"
  sha256 "c43f6edd4739da8ccf97d7d82de742e74a81c022445cb08388608d77080e738f"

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
