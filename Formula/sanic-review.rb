class SanicReview < Formula
  desc "Human-guided LLM review of GitHub PRs."
  homepage "https://github.com/quodlibetor/sanic-review"
  version "0.0.7"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/sanic-review/releases/download/v0.0.7/sanic-review-aarch64-apple-darwin.tar.xz"
      sha256 "ba496804075ca2dc8114ae765b3923b05261d32a4a9b74e07b39a2ec4f59139b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/sanic-review/releases/download/v0.0.7/sanic-review-x86_64-apple-darwin.tar.xz"
      sha256 "a39ebfb2db48c1e913bba465e3db6f073f9a11be39cbaeba6155dd922416a842"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/sanic-review/releases/download/v0.0.7/sanic-review-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0041cf3203ace8a764a41638c92a5f88ee3c9a83911d9828bc1de111e87ccb73"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/sanic-review/releases/download/v0.0.7/sanic-review-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0ab1643cc97cfc19ff2e9aa373ab19305ab82b20c36767175b1e00f964e8b35e"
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
