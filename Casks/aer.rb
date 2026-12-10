cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.40"
  sha256 arm:          "fc36ea2aafcad52018175c38aaad6508266ec9afd192008ca5bca2c8202c0854",
         x86_64:       "4d6c47616630c6a54f203f44c8047348f1f7b395b9b5565eb713c780f677b1a5",
         arm64_linux:  "03192f7e79a925a49c516923de139a3f48ada5cb2fd2292101e958380318d374",
         x86_64_linux: "bd47500debdfbb08226bfd9a3deccd58f4ebd911e80dd64327558dded5d9caae"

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
