# typed: strict
# frozen_string_literal: true

cask "reshelf" do
  version "1.19.0"
  sha256 "2c6701ae51d95e546cf5f1e4f5272308d9d9fa33dea5fc08df0f3b580cb90056"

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
