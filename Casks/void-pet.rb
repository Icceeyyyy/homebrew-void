# Homebrew cask for Void. Don't edit the filled-in copy by hand: tools/make-cask.sh writes it from this template,
# the version in Info.plist and dist/SHA256SUMS.txt. It goes in a tap repository named homebrew-<something>.
cask "void-pet" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.0"
  sha256 arm:   "d624aa0f46a29244ea675a31bfb7bb274654fddef7d70f52b44e94247581f005",
         intel: "3c6e309f9ed203fb4c682dd98fec5f94a372643febc33faf8b25b0a87b49851f"

  url "https://github.com/Icceeyyyy/void-pet/releases/download/v#{version}/Void-#{version}-macOS-#{arch}.dmg"
  name "Void"
  desc "Hooded desktop pet that keeps files, notes and reminders"
  homepage "https://github.com/Icceeyyyy/void-pet"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Another cask, the Void code editor, also installs Void.app.
  conflicts_with cask: "void"
  depends_on macos: :monterey

  app "Void.app"

  zap trash: [
    "~/Library/Application Support/Void",
    "~/Library/Preferences/local.desktoppet.void.plist",
  ]

  caveats <<~EOS
    Void isn't signed with an Apple developer ID, so the first time you open it macOS
    says it can't verify it. Click Done (not Move to Trash), then open
    System Settings → Privacy & Security and click Open Anyway next to Void.

    `brew uninstall --zap void-pet` also deletes Void's Pocket (the files you gave it).
  EOS
end
