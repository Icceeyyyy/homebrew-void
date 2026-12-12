# Homebrew cask for Void. Don't edit the filled-in copy by hand: tools/make-cask.sh writes it from this template,
# the version in Info.plist and dist/SHA256SUMS.txt. It goes in a tap repository named homebrew-<something>.
cask "void-pet" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.0"
  sha256 arm:   "a5bf4b8818e2ee906caaf0dce5f23b73e7de5468fe11911f38278b9f495a8f0e",
         intel: "8f64988c28aed2d4272bfd8a5b748c79b2903be3c1c00dbc2d35519265136f49"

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
