cask "pharos" do
  disable! date: "2026-12-03", because: "the Swift app is retired; use the Pharos Node formula"
  version "0.11.1"
  sha256 "d5f83a108098ded0d9ebe8427eed9c960adf643ecccc11175c20b66e955c4a30"

  url "https://github.com/baixianger/pharos/releases/download/v#{version}/Pharos-#{version}.dmg"
  name "Pharos"
  desc "Project manager and coding-agent launcher"
  homepage "https://github.com/baixianger/pharos"

  # Pharos updates itself via Sparkle, so let Homebrew defer to it.
  auto_updates true
  depends_on macos: :tahoe

  app "Pharos.app"

  zap trash: [
    "~/Library/Caches/me.pai.pharos",
    "~/Library/HTTPStorages/me.pai.pharos",
    "~/Library/Preferences/me.pai.pharos.plist",
  ]
end
