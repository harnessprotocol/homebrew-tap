cask "harness-kit@nightly" do
  version "20270101"
  sha256 "fc9f060ca013f406a4e18257b0a8e2cece8f8aa1c1eda4cade6d0a2c3e2f3c5c"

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
