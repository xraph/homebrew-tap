class OctopusCli < Formula
  desc "CLI for Octopus API Gateway"
  homepage "https://octopus.io"
  version "0.6.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xraph/octopus/releases/download/v0.6.2/octopus-cli-aarch64-apple-darwin.tar.xz"
      sha256 "84ce8b524c786a3095a36f830934a97cd0cc1dfc1d41ddc1cad6e2a678aa6a83"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xraph/octopus/releases/download/v0.6.2/octopus-cli-x86_64-apple-darwin.tar.xz"
      sha256 "9f3fd04a05aad4cbfdfe9ef09bd78eddd674f97676a90a12840e90d04bb678a3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/xraph/octopus/releases/download/v0.6.2/octopus-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bf2588c140347f5f4a994f14a5132547346ec684cc26d51aad7f5baa9e9bddc3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xraph/octopus/releases/download/v0.6.2/octopus-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cbd026f307f9508a99291f9719598e1218e20aa8dde1238d3cfd35e45b279df2"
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
