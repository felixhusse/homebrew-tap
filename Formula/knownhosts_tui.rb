class KnownhostsTui < Formula
  desc "TUI for managing SSH known_hosts entries"
  homepage "https://github.com/felixhusse/knownhosts_tui"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/felixhusse/knownhosts_tui/releases/download/v0.1.0/knownhosts_tui_0.1.0_darwin_amd64.tar.gz"
      sha256 "022df61ed94041e3cd0d8041f1f801b909245bd6a007527de29ff2aa6c43e250"
    end
    on_arm do
      url "https://github.com/felixhusse/knownhosts_tui/releases/download/v0.1.0/knownhosts_tui_0.1.0_darwin_arm64.tar.gz"
      sha256 "76f9fc17d62d8d4d1e1a4444f1369d220713eabe371793c0e2d26b71951732e4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/felixhusse/knownhosts_tui/releases/download/v0.1.0/knownhosts_tui_0.1.0_linux_amd64.tar.gz"
      sha256 "37fc5e4886873ccfdbf21406453046ee29e556a72770079e7e16331ac5fb9197"
    end
    on_arm do
      url "https://github.com/felixhusse/knownhosts_tui/releases/download/v0.1.0/knownhosts_tui_0.1.0_linux_arm64.tar.gz"
      sha256 "8e7b95a5b97bd51de16a87f405f78731b5143dc750ef51e9927828612db509fe"
    end
  end

  def install
    bin.install "knownhosts_tui"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/knownhosts_tui --help 2>&1", 1)
  end
end
