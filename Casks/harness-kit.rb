cask "harness-kit" do
  version "0.20.0"
  sha256 "ee0b17f762953c5979b367f8915dcde171b535f83d0415cf657886657d3419d5"

  url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/HarnessKit-v#{version}-darwin-arm64.dmg"
  name "Harness Kit"
  desc "Desktop app for managing AI coding tool configurations"
  homepage "https://github.com/harnessprotocol/harness-kit"

  # Only an Apple silicon build ships today. Linux gets an AppImage and a .deb
  # from the GitHub release instead of a cask.
  depends_on arch: :arm64

  app "Harness Kit.app"

  zap trash: [
    "~/Library/Application Support/com.harnesskit.desktop",
    "~/Library/Caches/com.harnesskit.desktop",
  ]
end
