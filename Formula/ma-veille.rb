class MaVeille < Formula
  desc "Terminal dashboard for RSS feeds and Homebrew updates"
  homepage "https://github.com/AntoineJT/ma-veille"
  url "https://github.com/AntoineJT/ma-veille/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "ebc2ae27b2fce0b554823b8835a2459a41f203d45f76975368a7ce1559582524"
  license "GPL-3.0-or-later"
  head "https://github.com/AntoineJT/ma-veille.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    # After 0.4.0 each program has its own crate, and cargo refuses to install from the
    # repository's root. Drop the condition when `url` moves to the next release.
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "crates/tui")
      system "cargo", "install", *std_cargo_args(path: "crates/daemon")
    else
      system "cargo", "install", *std_cargo_args
    end
    pkgshare.install "config.toml.example"
  end

  def caveats
    <<~EOS
      ma-veille works without a config file. Add RSS feeds from the TUI with `+`.
      To remove a feed or change other settings, edit config.toml. Without one
      yet, start from the commented example (-n keeps an existing file):
        mkdir -p "$HOME/Library/Application Support/ma-veille"
        cp -n #{opt_pkgshare}/config.toml.example \\
          "$HOME/Library/Application Support/ma-veille/config.toml"

      Start the background daemon now and at every login with:
        brew services start ma-veille
    EOS
  end

  service do
    run opt_bin/"ma-veille-daemon"
    keep_alive true
    log_path var/"log/ma-veille-daemon.log"
    error_log_path var/"log/ma-veille-daemon.log"
  end

  test do
    # Any version: a --HEAD build is versioned "HEAD-<sha>" by Homebrew,
    # while the binaries report the crate version.
    assert_match(/^ma-veille \d+\.\d+\.\d+$/, shell_output("#{bin}/ma-veille --version"))
    assert_match(/^ma-veille-daemon \d+\.\d+\.\d+$/, shell_output("#{bin}/ma-veille-daemon --version"))
  end
end
