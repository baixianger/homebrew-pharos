cask "pharos" do
  version "0.11.0"
  sha256 "e682e441b2171a934bac72d752ff31e04e60990cd20410cbb161a7f99b4b77b4"

  url "https://github.com/baixianger/pharos/releases/download/v#{version}/Pharos-#{version}.dmg",
      verified: "github.com/baixianger/pharos/"
  name "Pharos"
  desc "Project manager and coding-agent launcher"
  homepage "https://github.com/baixianger/pharos"

  # Pharos updates itself via Sparkle, so let Homebrew defer to it.
  auto_updates true
  depends_on macos: ">= :tahoe"

  app "Pharos.app"

  zap trash: [
    "~/Library/Application Support/Pharos",
    "~/Library/Caches/me.pai.pharos",
    "~/Library/HTTPStorages/me.pai.pharos",
    "~/Library/Preferences/me.pai.pharos.plist",
  ]
end
