class SanicReview < Formula
  desc "Human-guided LLM review of GitHub PRs."
  homepage "https://github.com/quodlibetor/sanic-review"
  version "0.0.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/sanic-review/releases/download/v0.0.3/sanic-review-aarch64-apple-darwin.tar.xz"
      sha256 "c9d280adf01a31c187912ae08e3c1b4d57e6db2f4229dd61fd1d1bdefaf0ad3d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/sanic-review/releases/download/v0.0.3/sanic-review-x86_64-apple-darwin.tar.xz"
      sha256 "af4834dd06751c05a81cbadf8b427b9766cc87cc9d47ece60cd0288665af0502"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/sanic-review/releases/download/v0.0.3/sanic-review-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "25c171bd0b63ba2bc7bfa08adad4713e1b5228c7ec33fa68a445e74355099b82"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/sanic-review/releases/download/v0.0.3/sanic-review-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0b91d4e4370871988df3a91e6a766a8a62b2aa306b2bb0fc26af775a9256ac24"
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
