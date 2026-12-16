class HarnessKitNightly < Formula
  desc "Compile and validate harness.yaml for AI coding tools (nightly)"
  homepage "https://github.com/harnessprotocol/harness-kit"
  version "20261216"
  license "Apache-2.0"

  # The nightly workflow stamps each sha256 through scripts/stamp-homebrew.sh,
  # which finds the line by its trailing `# <target>` comment. Keep the comments.
  on_macos do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-darwin-arm64.tar.gz"
      sha256 "2f8d051fd93f3fe2eac8770d5facfdcbe3cfad54bdcd1092e09857f9740979d6" # darwin-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-darwin-x64.tar.gz"
      sha256 "8db02be4b5bb3c6e8cf9cc89dd20bfeea4a3dfff757c07008000ec6308511ae9" # darwin-x64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-linux-arm64.tar.gz"
      sha256 "aca42619eefe993958bc8c4283bbc74923d6abe2d9ba00188b9108df9e1e33f9" # linux-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-linux-x64.tar.gz"
      sha256 "4f8d43abd8ec99555fa4f7c2174871f72868b2d6b46e972bb012cd3872dbaff4" # linux-x64
    end
  end

  def install
    bin.install "harness-kit" => "harness-kit-nightly"
  end

  test do
    system bin/"harness-kit-nightly", "--version"
  end
end
