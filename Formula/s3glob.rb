class S3glob < Formula
  desc "A fast aws s3 ls and downloader that supports glob patterns"
  homepage "https://github.com/quodlibetor/s3glob"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/s3glob/releases/download/v0.5.0/s3glob-aarch64-apple-darwin.tar.xz"
      sha256 "61e415f79c9e7b7eb50dea561becdeb5b6bbef1fd0db5c38df1dbd420045129c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/s3glob/releases/download/v0.5.0/s3glob-x86_64-apple-darwin.tar.xz"
      sha256 "124e877041161885e33a0d922f232986d7f0dab8a6b820759b5753843848e128"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/s3glob/releases/download/v0.5.0/s3glob-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3ad4cfa7bc5ba299a716437c5810565ca7ef47e923c7c6bbc3565b5b47829291"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/s3glob/releases/download/v0.5.0/s3glob-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6ff45c87d15e7e78d408237230598fd9034d5fe202a175934208a96cc2f03240"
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
      bin.install "s3glob"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "s3glob"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "s3glob"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "s3glob"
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
