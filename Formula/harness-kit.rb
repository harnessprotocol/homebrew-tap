class HarnessKit < Formula
  desc "Compile and validate harness.yaml for AI coding tools"
  homepage "https://github.com/harnessprotocol/harness-kit"
  # `version` must be declared before it's interpolated into the urls below —
  # Homebrew's formula DSL evaluates the class body top-to-bottom, so a `url`
  # referencing #{version} above its `version` line resolves against nil and
  # silently degrades to a malformed download URL.
  version "0.18.0"
  license "Apache-2.0"

  # The release workflow stamps each sha256 through scripts/stamp-homebrew.sh,
  # which finds the line by its trailing `# <target>` comment. Keep the comments.
  on_macos do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-darwin-arm64.tar.gz"
      sha256 "8f712a397c62efa8e96a34f01061dd6bdcb1550ab61c1a2a1f581454382aed7e" # darwin-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-darwin-x64.tar.gz"
      sha256 "3c965b1cfbe40dd16136bc7658b936e0271eace78285ff07e5b6143f7cdc851b" # darwin-x64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-linux-arm64.tar.gz"
      sha256 "cba7ea38a630a4677aaeadf4c4773efae3657d71aac2d4af72c50d07146b75f0" # linux-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-linux-x64.tar.gz"
      sha256 "74dd95f27a0d118a765f591f3081ba8b30d23e0c58b2730b4cb06c05f738646e" # linux-x64
    end
  end

  def install
    bin.install "harness-kit"
    # `harness` is a shorter alias for the same binary — README examples and
    # docs use it interchangeably with `harness-kit`.
    bin.install_symlink "harness-kit" => "harness"
  end

  test do
    system bin/"harness-kit", "--version"
  end
end
