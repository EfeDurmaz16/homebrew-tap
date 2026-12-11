class FabricNode < Formula
  desc "The fabric command: run the node, pair nodes, and make, run, suspend, move and resume jobs"
  homepage "https://github.com/EfeDurmaz16/fabric"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.1.0/fabric-aarch64-apple-darwin.tar.gz"
      sha256 "ccff46f747d32187c3948b58ab3bdd0cbc9e1b5dd83489aa4b0befc9fbb4436e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.1.0/fabric-x86_64-apple-darwin.tar.gz"
      sha256 "f7f19e04ff701238807f014bab5582aac707488ea2e16aa61fc99ee10f730609"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.1.0/fabric-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f19f8593c310a3c7babc77472e6f11d2a5b128158bf016d3ad1af3c4b42c7e60"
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
