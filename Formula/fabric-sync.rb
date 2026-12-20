class FabricSync < Formula
  desc "Push and pull a working tree, with its uncommitted work and its caches, to a directory or over SSH or Herdr"
  homepage "https://github.com/EfeDurmaz16/fabric"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.4.0/fabric-sync-aarch64-apple-darwin.tar.gz"
      sha256 "ba740388ffb9a7649361e5deadebcc77addcfd6b81da914a217efc3afb7981af"
    end
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.4.0/fabric-sync-x86_64-apple-darwin.tar.gz"
      sha256 "e69aa87492e73e7ff6f1aee5104074e4d7ef3a684c5ee60cbeed4f9bf1e1779d"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.4.0/fabric-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "40361d6c8437136c1c850b4613208b72c4a7120049af219ab5116bf8250d87fc"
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
