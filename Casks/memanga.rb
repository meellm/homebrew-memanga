cask "memanga" do
  arch arm: "arm64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "b751fe74d27304292c872f66dcb143734fdf8b005d8f6c3a7e542e709575be77",
         intel: "1c47cab71b1754ca609e4285df7fada399a953e9525c3f5705867b49611b4b5e"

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
