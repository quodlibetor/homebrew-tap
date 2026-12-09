class PrRoundup < Formula
  desc "A local page that groups your open pull requests by tag and copies them for Slack"
  homepage "https://github.com/quodlibetor/pr-roundup"
  version "0.0.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/pr-roundup/releases/download/v0.0.2/pr-roundup-aarch64-apple-darwin.tar.xz"
      sha256 "5a9c53f7ce2eef8ac4d049511d47873d5dfcd5652092165d5154d6fb2237268f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/pr-roundup/releases/download/v0.0.2/pr-roundup-x86_64-apple-darwin.tar.xz"
      sha256 "edd0ff4b0f4d672080e89a871afda72ccfc0cb1c9fcbf009591f64e75fd61c83"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/pr-roundup/releases/download/v0.0.2/pr-roundup-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c3f42aefae091f69f1c043cc9281b852a7d4c8dfdcd6e0ed18bf890252a6e464"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/pr-roundup/releases/download/v0.0.2/pr-roundup-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8263d7ed12c6af2e562e2d836bc5797b535fc05126da4139a3ed21b5d367c286"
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
      bin.install "pr-roundup"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "pr-roundup"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "pr-roundup"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "pr-roundup"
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
