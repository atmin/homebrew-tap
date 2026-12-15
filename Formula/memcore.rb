class Memcore < Formula
  desc "Long-term memory for coding agents"
  homepage "https://memco.re"
  version "0.22.1"

  on_macos do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.22.1/memcore-darwin-arm64", using: :nounzip
      sha256 "0d9e865332265d1cbccced3a249398d7ddf5e0cc5ef25e6fe3369045e5bc7dfe"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.22.1/memcore-darwin-amd64", using: :nounzip
      sha256 "c6ff757e88098c1bf04872c662fdbef47517541ee568fc63433d4db539733e8f"
      depends_on arch: :x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.22.1/memcore-linux-arm64", using: :nounzip
      sha256 "0e2ddf41939b6be47a2731ac67193422fd8c440781d1126640e75ab0c07eb09d"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.22.1/memcore-linux-amd64", using: :nounzip
      sha256 "1ddad82f1d4158d14f3b9d706276f3b65cf5b6e17d976444ec7d4fcce359bbf0"
      depends_on arch: :x86_64
    end
  end

  def install
    bin.install Dir["memcore-*"].first => "memcore"
    chmod 0555, bin/"memcore"
  end

  def caveats
    <<~EOS
      To add the application of the wiki, run this after the installation and after each upgrade:
        memcore ui --install
    EOS
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/memcore version").split[1]
  end
end
