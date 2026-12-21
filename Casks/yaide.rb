cask "yaide" do
  version "0.1.1,2a9982a"
  sha256 "ea68c0c5513b3c634e0631b2047197ecc46d21a7c30d50c6af6190ed7d1c2d1d"

  url "https://yaide.d9t.dev/download/yaide-#{version.csv.first}-#{version.csv.second}-macos-universal.zip"
  name "yAIde"
  desc "Native IDE for directing the AI agents that write the code"
  homepage "https://yaide.d9t.dev/"

  livecheck do
    url "https://yaide.d9t.dev/download/latest.json"
    strategy :json do |json|
      "#{json["version"]},#{json["build"]}"
    end
  end

  depends_on macos: :monterey

  app "yaide-#{version.csv.first}-#{version.csv.second}-macos-universal/yaide.app"
  binary "yaide-#{version.csv.first}-#{version.csv.second}-macos-universal/yaide-check"

  zap trash: [
    "~/Library/Application Support/yaide",
    "~/Library/Caches/dev.yaide.app",
    "~/Library/Preferences/dev.yaide.app.plist",
    "~/Library/Saved Application State/dev.yaide.app.savedState",
  ]

  caveats <<~EOS
    yAIde runs Claude Code on your own Claude subscription: install the claude CLI and sign in.
    To see what's missing, each with how to fix it:
      yaide-check doctor
  EOS
end
