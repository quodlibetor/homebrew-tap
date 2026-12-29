class Flock < Formula
  desc "Run a command while holding an atomic, OS-managed, death-safe file lock"
  homepage "https://github.com/quodlibetor/flock"
  version "0.0.9"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.9/flock-aarch64-apple-darwin.tar.xz"
      sha256 "b1d28c0e328daaf3b154ceafc19a0b66932c8b61a5f6ad8156b00b01f73f0f2a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.9/flock-x86_64-apple-darwin.tar.xz"
      sha256 "c6c3d47a3b1b522989c4fed388495d11964c1ec931d2ce6715788cca3d537feb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.9/flock-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a9a621f4d19480733c898924ffee0f07eeef2b872178d2a509935f12e4f83c39"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.9/flock-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "11b21c7ac95ff28d1db3033495eea13b68f6442c5781c2c0a65314d2e0d00680"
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
