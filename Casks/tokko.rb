cask "tokko" do
  version "0.5.0"
  sha256 "ccff35d7114dcb6f1b93b5f9b997a6391a7539ce652d5329bbc5999963a5bebe"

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
