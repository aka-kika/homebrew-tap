# typed: strict
# frozen_string_literal: true

cask "reshelf" do
  version "1.18.0"
  sha256 "6c760bc4ef2b17f33fd2dbffefe106acbb1ad4697c0cfdfc99cb4030a205ca2d"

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
