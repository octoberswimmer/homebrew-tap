cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.48"
  sha256 arm:          "7a95559e311a82e52882f98044ca358506b03ecc26e55335ecacdc8ecab68dc9",
         x86_64:       "549a629ee890dac02b63bb8b5fde7890d2ed2bb873bc3da97dce0107ad302d83",
         arm64_linux:  "df658fb797f0ae4b42c707dbd8ce84986446b202a181b93559e02d19d9753598",
         x86_64_linux: "c7ba573d65dd9e650edf7e9caaaa3cfa1df1858a3ce33f9ecc876696622cf48f"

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
