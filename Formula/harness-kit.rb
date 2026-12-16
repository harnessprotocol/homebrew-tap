class HarnessKit < Formula
  desc "Compile and validate harness.yaml for AI coding tools"
  homepage "https://github.com/harnessprotocol/harness-kit"
  # `version` must be declared before it's interpolated into the urls below —
  # Homebrew's formula DSL evaluates the class body top-to-bottom, so a `url`
  # referencing #{version} above its `version` line resolves against nil and
  # silently degrades to a malformed download URL.
  version "0.20.0"
  license "Apache-2.0"

  # The release workflow stamps each sha256 through scripts/stamp-homebrew.sh,
  # which finds the line by its trailing `# <target>` comment. Keep the comments.
  on_macos do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-darwin-arm64.tar.gz"
      sha256 "d328637974e68f5ddcf0ff4994d62ffd439e4b7ea8e0085deda1183ae0f74e6d" # darwin-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-darwin-x64.tar.gz"
      sha256 "ab836c7ae1bed99c6b89cb19153501396819c04d992d4a7f3276911c65c4e56a" # darwin-x64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-linux-arm64.tar.gz"
      sha256 "c9da3ab9892e0ced5684795b9d9b09c65fa36797231f6c72b818be68a50d8571" # linux-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-linux-x64.tar.gz"
      sha256 "8e3ecb1de9fb919c1d63d408176511318b7be876034cd3c874dcd7456f34a4c5" # linux-x64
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
