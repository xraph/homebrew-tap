class OctopusCli < Formula
  desc "CLI for Octopus API Gateway"
  homepage "https://octopus.io"
  version "0.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xraph/octopus/releases/download/v0.6.1/octopus-cli-aarch64-apple-darwin.tar.xz"
      sha256 "e3ab5e463721e009982476711c02e3458a147fc9f3d4ecff537d8c09336cba34"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xraph/octopus/releases/download/v0.6.1/octopus-cli-x86_64-apple-darwin.tar.xz"
      sha256 "4f438809e8e2d0278eb7a7deca1e42e0bf7e0f6b5aa1ed0ba37e4955810640cc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/xraph/octopus/releases/download/v0.6.1/octopus-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "730bdb912244d6c8bd5e372f1eba4d1f09197c84b664c4e07bee6d5279347c09"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xraph/octopus/releases/download/v0.6.1/octopus-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1de1edb96ea7baa19f08c60897e9271b0213ad839bbc32972c55015112b77012"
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
