class FabricNode < Formula
  desc "The fabric command: run the node, pair nodes, and make, run, suspend, move and resume jobs"
  homepage "https://github.com/EfeDurmaz16/fabric"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.3.0/fabric-aarch64-apple-darwin.tar.gz"
      sha256 "ad6056ddeaa1f59f9aa5bf929d814da60d95ea38895b4a8de8fedbe3f7df04e4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.3.0/fabric-x86_64-apple-darwin.tar.gz"
      sha256 "e66b431098790b2405113f4918911132d7d28020ed0056eb01a6a9aeb3ac08ae"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.3.0/fabric-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7dba757ecb8ab96b3c2f3588612e676bfda9780e15e67a2de240fe28f926ddf5"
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
