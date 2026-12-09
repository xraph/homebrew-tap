class OctopusCli < Formula
  desc "CLI for Octopus API Gateway"
  homepage "https://octopus.io"
  version "0.6.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xraph/octopus/releases/download/v0.6.3/octopus-cli-aarch64-apple-darwin.tar.xz"
      sha256 "4f250759bea5db29da84f45b1f771e2735e465e92ae64497d74c90fea40b415b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xraph/octopus/releases/download/v0.6.3/octopus-cli-x86_64-apple-darwin.tar.xz"
      sha256 "6e3220b313fa89e29765dfce5d2dbf9cffdf7a739db25e30bb667f90d8e6d8c2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/xraph/octopus/releases/download/v0.6.3/octopus-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a4569e73ac98f916c14aef1e7a497e9451df5265d73e8eb083eaba1c8a0bf41d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xraph/octopus/releases/download/v0.6.3/octopus-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "90dc6085f3678b305f50e76d48c9a2c8cb8d4ff4a1277c458e78ce683af6e527"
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
