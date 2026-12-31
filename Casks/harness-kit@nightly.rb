cask "harness-kit@nightly" do
  version "20261231"
  sha256 "34d0fd4d335e143edf83864c181ea31089977e63d478cd758f3fa526dda718c7"

  url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/HarnessKit-nightly-darwin-arm64.dmg"
  name "Harness Kit (Nightly)"
  desc "Desktop app for managing AI coding tool configurations (nightly build)"
  homepage "https://github.com/harnessprotocol/harness-kit"

  # Only an Apple silicon build ships today. Linux gets an AppImage and a .deb
  # from the GitHub release instead of a cask.
  depends_on arch: :arm64

  app "Harness Kit.app"

  caveats <<~EOS
    This is a nightly build from main. Expect rough edges.
  EOS

  zap trash: [
    "~/Library/Application Support/com.harnesskit.desktop",
    "~/Library/Caches/com.harnesskit.desktop",
  ]
end
