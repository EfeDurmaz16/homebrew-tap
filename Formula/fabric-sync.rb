class FabricSync < Formula
  desc "Push and pull a working tree, with its uncommitted work and its caches, to a directory or over SSH"
  homepage "https://github.com/EfeDurmaz16/fabric"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.3.0/fabric-sync-aarch64-apple-darwin.tar.gz"
      sha256 "f72e18b11e461ba591a965dabc141e5366534416ddbc7e4758e3aaebf2115655"
    end
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.3.0/fabric-sync-x86_64-apple-darwin.tar.gz"
      sha256 "2d6e8fd71b6df5252b79539d89004cd1a11e8f5baf6be7bf4c6ac72403c80583"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.3.0/fabric-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e02f5662bab5ad13a79c5c6901ed8e81e4852d0da6dc76f88b0aba248e90ce91"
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
      bin.install "fabric-sync"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "fabric-sync"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "fabric-sync"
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
