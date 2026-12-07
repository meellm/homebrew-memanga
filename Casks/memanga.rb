cask "memanga" do
  arch arm: "arm64", intel: "x64"

  version "0.6.0"
  sha256 arm:   "ae11df5185f52c048b847828d26085d499f712f8b473749928bf647b65911940",
         intel: "840ce8675614e62a98a3d5b85d36a8b130ca176420167741db10df034b302b9c"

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
