class SanicReview < Formula
  desc "Human-guided LLM review of GitHub PRs."
  homepage "https://github.com/quodlibetor/sanic-review"
  version "0.0.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/sanic-review/releases/download/v0.0.6/sanic-review-aarch64-apple-darwin.tar.xz"
      sha256 "c2815c3efe63a5460990f245fa654f4f5212c6bd2649019d7830bbc31c7835a9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/sanic-review/releases/download/v0.0.6/sanic-review-x86_64-apple-darwin.tar.xz"
      sha256 "f902b0714e0a7346c91fcdeecbc1935ca7554afacedd75089a0f748bda62fc14"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/sanic-review/releases/download/v0.0.6/sanic-review-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "38a8879ceb88838051e2e48cb9e9882b7c082f8a8e60ccf545a72786149fbebf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/sanic-review/releases/download/v0.0.6/sanic-review-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "110c29e54be435ed5e2cb0fec54dc5618921f6deb00aef5eb3624564ff9b2d0d"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "sanic-review"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "sanic-review"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "sanic-review"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "sanic-review"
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
