class OctopusCli < Formula
  desc "CLI for Octopus API Gateway"
  homepage "https://octopus.io"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xraph/octopus/releases/download/v0.7.0/octopus-cli-aarch64-apple-darwin.tar.xz"
      sha256 "7f6329f1ec738cebaacfc97ddefee9255e1e5100abb054ba77b4e731ccbd0ff6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xraph/octopus/releases/download/v0.7.0/octopus-cli-x86_64-apple-darwin.tar.xz"
      sha256 "b5c24ad059c1503c293ab5f51aa3c19ce8c81d89bcf23921374ca3f5ec213f04"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/xraph/octopus/releases/download/v0.7.0/octopus-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ebddabd8b7d70fbcd04b267d19411374b7db21e0d837593880f77f08fac2f9b1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xraph/octopus/releases/download/v0.7.0/octopus-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c6adc4fc61383c42ff9f2fd0077a4e97f861f62ecd841c34e301f4eae984f30d"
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
      bin.install "octopus"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "octopus"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "octopus"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "octopus"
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
