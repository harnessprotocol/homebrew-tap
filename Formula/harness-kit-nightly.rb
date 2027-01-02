class HarnessKitNightly < Formula
  desc "Compile and validate harness.yaml for AI coding tools (nightly)"
  homepage "https://github.com/harnessprotocol/harness-kit"
  version "20270102"
  license "Apache-2.0"

  # The nightly workflow stamps each sha256 through scripts/stamp-homebrew.sh,
  # which finds the line by its trailing `# <target>` comment. Keep the comments.
  on_macos do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-darwin-arm64.tar.gz"
      sha256 "f569ceee568074758ccfd65bc081301e3c8ba87e88ab338965ed07c6a73677f9" # darwin-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-darwin-x64.tar.gz"
      sha256 "2273cba262b2f42ad90fd96496a186b2aeb94e6be3f9fbcf0a84514e965bc0d1" # darwin-x64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-linux-arm64.tar.gz"
      sha256 "d4c084daf9918a4a8a768eaff7033212ac2a6cb340fa64261e1ec5b2109376e8" # linux-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-linux-x64.tar.gz"
      sha256 "547823668019c337f9e62b6257cf8c95cae7846520ff56d923d5c21ac5d98881" # linux-x64
    end
  end

  def install
    bin.install "harness-kit" => "harness-kit-nightly"
  end

  test do
    system bin/"harness-kit-nightly", "--version"
  end
end
