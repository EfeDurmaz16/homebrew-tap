class FabricNode < Formula
  desc "The fabric command: run the node, pair nodes, and make, run, suspend, move and resume jobs"
  homepage "https://github.com/EfeDurmaz16/fabric"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.5.0/fabric-aarch64-apple-darwin.tar.gz"
      sha256 "d1ef00c54dd1cb9f978ff1dc6e34c37e2832a874fcff73bd4d6f0349e990c2d3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.5.0/fabric-x86_64-apple-darwin.tar.gz"
      sha256 "2f76c336811eeb6fa1e3b2e3d4bbd9ecc34581309832bdbac4a8281045863153"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.5.0/fabric-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49bfddfcbedab15f80e14dd749f5f568df1315acbdca52e6feed05ff1ebbcb86"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
      bin.install "fabric"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "fabric"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "fabric"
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
