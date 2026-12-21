cask "memanga" do
  arch arm: "arm64", intel: "x64"

  version "1.0.1"
  sha256 arm:   "b23c450b6a3d505da156aad99a70bb6034098c8ee863cf1c71598c27d3cfb22c",
         intel: "c540a6ad9f054192e85734de6b998cb8f07d7c3731c21e2ea44001e60aa3d7aa"

  on_arm do
    depends_on macos: :sonoma
  end
  on_intel do
    depends_on macos: :ventura
  end

  url "https://github.com/meellm/MeManga/releases/download/v#{version}/MeManga-macos-#{arch}.dmg"
  name "MeManga"
  desc "Manga tracker, downloader and reader"
  homepage "https://github.com/meellm/MeManga"

  app "MeManga.app"

  zap trash: [
    "~/.config/memanga",
    "~/Library/Application Support/memanga",
    "~/Library/Saved Application State/com.memanga.MeManga.savedState",
  ]

  caveats <<~EOS
    If macOS blocks the first launch of MeManga, close the warning, open
    System Settings > Privacy & Security and click "Open Anyway" next to
    the message about MeManga. This happens with releases that Apple has
    not notarized; later launches open normally.
  EOS
end
