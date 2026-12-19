class Memcore < Formula
  desc "Long-term memory for coding agents"
  homepage "https://memco.re"
  version "0.24.0"

  on_macos do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.24.0/memcore-darwin-arm64", using: :nounzip
      sha256 "42c5d8c4420c522fc44cd1ef0d8e4de905eebba22fb842e54da376509e06298e"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.24.0/memcore-darwin-amd64", using: :nounzip
      sha256 "440c77ca603ee6241bb76cc1fdff4c601b915aeb4e85cf4a540faa98ee158ec5"
      depends_on arch: :x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.24.0/memcore-linux-arm64", using: :nounzip
      sha256 "c7f60ad08a59fded9d3ca04e745a72995346224eff459d3e069a58d6d23fc14f"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.24.0/memcore-linux-amd64", using: :nounzip
      sha256 "6675ce91d8a19bdde5e0dd008eeb852d3da153fda9b2127ad19cd50120b9d185"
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
