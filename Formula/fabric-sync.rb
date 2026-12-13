class FabricSync < Formula
  desc "Push and pull a working tree, with its uncommitted work and its caches, to a directory or over SSH"
  homepage "https://github.com/EfeDurmaz16/fabric"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.2.0/fabric-sync-aarch64-apple-darwin.tar.gz"
      sha256 "5ca724ec17b1e7f30f165c22a22394f7e95fcb44e8d28fc30e809faf70e4dec7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.2.0/fabric-sync-x86_64-apple-darwin.tar.gz"
      sha256 "c31f2a6b778584d87e36b2d1dd8d89a1daf72e509a81e2774a4fcd04833c9343"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.2.0/fabric-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0592f58347e873dbf0c619f9bbb3a626bc9c5efc3c005618b397590149ca6023"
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
