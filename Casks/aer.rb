cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.54"
  sha256 arm:          "d3a10e497bd6c60af0fbc9a4d3ec0e80dc910de0b789b5a20c39d9a6640906e4",
         x86_64:       "ac822f255d0f8bc14b359b425c50919194f6b5582a8c6d1951e7bc8640b3575b",
         arm64_linux:  "9caee9235bdbfff8106c4bf96e68542ea5193caeab762edaf329c53c32eced63",
         x86_64_linux: "28584ec3e593d1c35ec5bab82555fd3c237c719dd0da34cbf914c5f3fbb74e2e"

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
