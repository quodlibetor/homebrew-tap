class Flock < Formula
  desc "Run a command while holding an atomic, OS-managed, death-safe file lock"
  homepage "https://github.com/quodlibetor/flock"
  version "0.0.10"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.10/flock-aarch64-apple-darwin.tar.xz"
      sha256 "1942dc620e355aea09ab4932c2f75a71d3319e7989acf71b11b3971833199758"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.10/flock-x86_64-apple-darwin.tar.xz"
      sha256 "03495d386e6b348cc917bd873105fac2d5bc16c64adb0fd33403c3606250101e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.10/flock-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d7c5e998bc7a32ae641d08a5d763842fad9eac46af1192bafe481d3896e1845e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/flock/releases/download/v0.0.10/flock-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6aadbad1aa9ecc0be4468bee69d7705e9f13d4e79adb8fded9b12d742a4edc31"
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
