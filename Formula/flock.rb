class Flock < Formula
  desc "Run a command while holding an atomic, OS-managed, death-safe file lock"
  homepage "https://github.com/quodlibetor/flock"
  version "0.0.11"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.11/flock-aarch64-apple-darwin.tar.xz"
      sha256 "7d1da51f11fffd78d58f199b240ca510b327de7be7ffd5130d53fa5548596776"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.11/flock-x86_64-apple-darwin.tar.xz"
      sha256 "61b91a372866cd2e1eab3f041fc00fa4d257188ae7f775055608f13c1b85eb01"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.11/flock-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f839e8a47c2cd149da12025a8872be2bdc55cb5bbea19f1437abfada6bb0fa90"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.11/flock-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "11a7a1f114f09b02e310777a85d10494e7b12ec59bae356698c2a6b6acd062b7"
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
