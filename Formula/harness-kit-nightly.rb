class HarnessKitNightly < Formula
  desc "Compile and validate harness.yaml for AI coding tools (nightly)"
  homepage "https://github.com/harnessprotocol/harness-kit"
  version "20261229"
  license "Apache-2.0"

  # The nightly workflow stamps each sha256 through scripts/stamp-homebrew.sh,
  # which finds the line by its trailing `# <target>` comment. Keep the comments.
  on_macos do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-darwin-arm64.tar.gz"
      sha256 "a648ebc291000e9b1aefe1f6d7f2612829f2ce63e8195cace1ff0a3c45b9dbd3" # darwin-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-darwin-x64.tar.gz"
      sha256 "aee9bedc771e4fd10a13da07615fbfd5d4edcc6ee35930682674d2fc5274e2c8" # darwin-x64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-linux-arm64.tar.gz"
      sha256 "dc0e46b3691099a91092745f5d6b6679ecf3c04f3b498386302e069dc8e091d6" # linux-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-linux-x64.tar.gz"
      sha256 "0b4934bee77218bb321401f720d07934f8f91377fb75310ad6b4bd511afcfdd3" # linux-x64
    end
  end

  def install
    bin.install "harness-kit" => "harness-kit-nightly"
  end

  test do
    system bin/"harness-kit-nightly", "--version"
  end
end
