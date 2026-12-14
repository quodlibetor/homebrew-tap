class S3glob < Formula
  desc "A fast aws s3 ls and downloader that supports glob patterns"
  homepage "https://github.com/quodlibetor/s3glob"
  version "0.4.19"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/s3glob/releases/download/v0.4.19/s3glob-aarch64-apple-darwin.tar.xz"
      sha256 "56edccfc2400a134eb442faefa40e7eb224ae32c46ade7e9fe830d1606d5529e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/s3glob/releases/download/v0.4.19/s3glob-x86_64-apple-darwin.tar.xz"
      sha256 "24721d1795c52ff8e516921426725e6d48aed3191a661ad439c3bad161e92cfd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/s3glob/releases/download/v0.4.19/s3glob-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6395a4147f6ce2ec02d009d20f8092bdd59a23f66f4fdeea960063ca3cb1c5d8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/s3glob/releases/download/v0.4.19/s3glob-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8ce41764df0fd4260e641c8608f8b9b53bc1b20aecef59d6af535e655b8159ae"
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
