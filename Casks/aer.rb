cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.49"
  sha256 arm:          "fa6df02284f13419f2e16ac3e15cf57aae10a75b2236720b285ab79224c6e6ae",
         x86_64:       "b127a074ac2088bbeab28204dd86bd67a830c461f82806acaa97a6a748a97082",
         arm64_linux:  "49278661d57240369dbf4c3c9acda7857ebd5c20e32b81b9ff5ed95b3f8053b1",
         x86_64_linux: "73cf8cc417a00cf033c5f95dad5b549ecee4699145b205e7abced06756f565f8"

  url "https://github.com/octoberswimmer/aer-dist/releases/download/v#{version}/aer_#{os}_#{arch}_v#{version}.zip"
  name "aer"
  desc "Apex Execution Runtime"
  homepage "https://www.octoberswimmer.com/tools/aer/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  binary "aer"
end
