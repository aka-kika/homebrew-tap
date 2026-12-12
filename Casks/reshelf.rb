# typed: strict
# frozen_string_literal: true

cask "reshelf" do
  version "1.17.3"
  sha256 "cc1f4737e7bd2d6ea05fd2c3f7a0659bbef0c4e1222a54155825c6f7b25a1e72"

  url "https://github.com/aka-kika/reshelf/releases/download/v#{version}/reshelf-#{version}.dmg"
  name "reshelf"
  desc "Local-first catalog for the open-source repos you want to remember"
  homepage "https://aka-kika.github.io/reshelf/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # reshelf updates itself with Sparkle; brew upgrade leaves it alone.
  auto_updates true
  depends_on macos: :sonoma

  app "reshelf.app"

  # Never ~/reshelf: it holds the user's catalog, backups and clones.
  zap trash: [
    "~/Library/Caches/com.kika.opensourceshelf",
    "~/Library/HTTPStorages/com.kika.opensourceshelf",
    "~/Library/Preferences/com.kika.opensourceshelf.plist",
  ]
end
