class PrRoundup < Formula
  desc "A local page that groups your open pull requests by tag and copies them for Slack"
  homepage "https://github.com/quodlibetor/pr-roundup"
  version "0.0.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/pr-roundup/releases/download/v0.0.3/pr-roundup-aarch64-apple-darwin.tar.xz"
      sha256 "4b145e3f4d3d4162f4721b0dd25f442c823c4433f875717b17f4427958e927ca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/pr-roundup/releases/download/v0.0.3/pr-roundup-x86_64-apple-darwin.tar.xz"
      sha256 "a24cee3a69aa68e14d646e3391fdc94b0901f16e38d4784575da2c2f0ca298e5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/quodlibetor/pr-roundup/releases/download/v0.0.3/pr-roundup-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "992f107f6320b181ad52aea78fb223f16add0b62f978348a3f558848ca797521"
    end
    if Hardware::CPU.intel?
      url "https://github.com/quodlibetor/pr-roundup/releases/download/v0.0.3/pr-roundup-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "26b47c0042acef8187fcf16597aa27dcef8f9d0279aa41f498d0c657c014d0c2"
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
