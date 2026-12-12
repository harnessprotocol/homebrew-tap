class HarnessKitNightly < Formula
  desc "Compile and validate harness.yaml for AI coding tools (nightly)"
  homepage "https://github.com/harnessprotocol/harness-kit"
  version "20261212"
  license "Apache-2.0"

  # The nightly workflow stamps each sha256 through scripts/stamp-homebrew.sh,
  # which finds the line by its trailing `# <target>` comment. Keep the comments.
  on_macos do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-darwin-arm64.tar.gz"
      sha256 "42851f459ffa1850ac008e2f8db52329b4ade721d6d7c9d2a97c87348c7972ab" # darwin-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-darwin-x64.tar.gz"
      sha256 "db785b38d4cbd844cf0a2ce196dfe16b13152e0c689c27b29415fdd813a2c9b5" # darwin-x64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-linux-arm64.tar.gz"
      sha256 "16e5786b4c9dc2ce9cbea48e14d01d57618c860224f1bc97c7647a89153e577a" # linux-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-linux-x64.tar.gz"
      sha256 "76dbbcd933ea945cd4451c8fb2247edaf1141582fa2a10a59e3db81ead8f9858" # linux-x64
    end
  end

  def install
    bin.install "harness-kit" => "harness-kit-nightly"
  end

  test do
    system bin/"harness-kit-nightly", "--version"
  end
end
