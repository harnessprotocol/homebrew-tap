class HarnessKitNightly < Formula
  desc "Compile and validate harness.yaml for AI coding tools (nightly)"
  homepage "https://github.com/harnessprotocol/harness-kit"
  version "20261213"
  license "Apache-2.0"

  # The nightly workflow stamps each sha256 through scripts/stamp-homebrew.sh,
  # which finds the line by its trailing `# <target>` comment. Keep the comments.
  on_macos do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-darwin-arm64.tar.gz"
      sha256 "d93a78dde2e79205a316800af3e7cf0e11753552297c073f1d77a7076c32ff1e" # darwin-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-darwin-x64.tar.gz"
      sha256 "90322c85cf8d0d35a8d73fe5751f1f84e9d5a82e191d60abb0e2e6c861258639" # darwin-x64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-linux-arm64.tar.gz"
      sha256 "5b97907c0621b5eb87660451bc3ce95a168d912767e8dc29681a531e67395f57" # linux-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/nightly/harness-kit-nightly-linux-x64.tar.gz"
      sha256 "dee32a2c994b8e6039adcd81ff6ef0a42d0350481c1f5db8547ba9793f2438d8" # linux-x64
    end
  end

  def install
    bin.install "harness-kit" => "harness-kit-nightly"
  end

  test do
    system bin/"harness-kit-nightly", "--version"
  end
end
