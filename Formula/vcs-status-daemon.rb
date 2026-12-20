class VcsStatusDaemon < Formula
  desc "A tool that caches VCS (jj/git) status so your shell prompt can be fast"
  homepage "https://github.com/quodlibetor/vcs-status-daemon"
  version "0.0.17"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/vcs-status-daemon/releases/download/v0.0.17/vcs-status-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "bf98cdf4f32b682a02bff6c2e7fa3200b4b812cec6f663ede52349ac98b6d453"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/vcs-status-daemon/releases/download/v0.0.17/vcs-status-daemon-x86_64-apple-darwin.tar.xz"
      sha256 "d95f0a0e382bf9d4b53811f14f8080def7920ecb39795c2dc4f64255bfe41a90"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/vcs-status-daemon/releases/download/v0.0.17/vcs-status-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3a29ad3ef2301bceda762c332609f8d22ad14beb93ccb9948c4c189cfbf0159b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/vcs-status-daemon/releases/download/v0.0.17/vcs-status-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "92eecb44bbf7ab5f0cc8dc1b1e17b2a30508cc04b0a8a2c8ca52c86ef873d719"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "vcs-status-daemon"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "vcs-status-daemon"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "vcs-status-daemon"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "vcs-status-daemon"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
