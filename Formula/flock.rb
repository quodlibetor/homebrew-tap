class Flock < Formula
  desc "Run a command while holding an atomic, OS-managed, death-safe file lock"
  homepage "https://github.com/quodlibetor/flock"
  version "0.0.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.6/flock-aarch64-apple-darwin.tar.xz"
      sha256 "d5b6360ba42f688a19795c6163ffc2d385418a983b2dbdeb284731d3e613e66d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.6/flock-x86_64-apple-darwin.tar.xz"
      sha256 "46c2c70fd93de3c6f012c7c769ab313d5631bc69ff9d41f3f2f25d2bfd45dc9d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.6/flock-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "dba25379c7eeb9e688a60fad8c507007c1a383a35a216c5d755a67d670f2959c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.6/flock-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "39a22e2f23a70b2fb75c4864377267852a48769a4a8f50ba8dae3547ca834693"
    end
  end
  license "MIT, APACHE-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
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
      bin.install "flock"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "flock"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "flock"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "flock"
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
