class HarnessKit < Formula
  desc "Compile and validate harness.yaml for AI coding tools"
  homepage "https://github.com/harnessprotocol/harness-kit"
  # `version` must be declared before it's interpolated into the urls below —
  # Homebrew's formula DSL evaluates the class body top-to-bottom, so a `url`
  # referencing #{version} above its `version` line resolves against nil and
  # silently degrades to a malformed download URL.
  version "0.19.0"
  license "Apache-2.0"

  # The release workflow stamps each sha256 through scripts/stamp-homebrew.sh,
  # which finds the line by its trailing `# <target>` comment. Keep the comments.
  on_macos do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-darwin-arm64.tar.gz"
      sha256 "b166995648d7b4eca39f6215307a60e6ea51eafffa080351db279c95732eb82c" # darwin-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-darwin-x64.tar.gz"
      sha256 "638967c3561fac22b483da73632e1d476ea118078c8519dd99998fe173fe6774" # darwin-x64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-linux-arm64.tar.gz"
      sha256 "60fbf9a865f2d1aeb5e22106a99b3fd2eb9878ebc5836f41b5ecddc3bdc3849a" # linux-arm64
    end
    on_intel do
      url "https://github.com/harnessprotocol/harness-kit/releases/download/v#{version}/harness-kit-v#{version}-linux-x64.tar.gz"
      sha256 "d1860b5ba6629c81b1250be9c24c308733def30a8090426d21d516d750190a17" # linux-x64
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
