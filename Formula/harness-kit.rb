class HarnessKit < Formula
  desc "Compile and validate harness.yaml for AI coding tools"
  homepage "https://github.com/harnessprotocol/harness-kit"
  # `version` must be declared before it's interpolated into the urls below —
  # Homebrew's formula DSL evaluates the class body top-to-bottom, so a `url`
  # referencing #{version} above its `version` line resolves against nil and
  # silently degrades to a malformed download URL.
  version "0.21.1"
  license "Apache-2.0"

  # The release workflow stamps each sha256 through scripts/stamp-homebrew.sh,
  # which finds the line by its trailing `# <target>` comment. Keep the comments.
  on_macos do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-darwin-arm64.tar.gz"
      sha256 "a353a7239f92c36b3e88848b7df4a1ff0c98cebd6536682d8ac8c1878b4e0a90" # darwin-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-darwin-x64.tar.gz"
      sha256 "1f9e8fdcb87d58369b44910bb77110f696a514b1c4754410ba248ba8688a475e" # darwin-x64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-linux-arm64.tar.gz"
      sha256 "8dad1690d3da4e4d8aefa51eb8b85ae732d899eea6a54271a9ea8b77e82a6361" # linux-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-linux-x64.tar.gz"
      sha256 "c62504587d1bfb276647f96c0374bebb88a709e5dea42e515cabeb3d9f96b619" # linux-x64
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
