class Memcore < Formula
  desc "Long-term memory for coding agents"
  homepage "https://memco.re"
  version "0.14.1"

  on_macos do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.14.1/memcore-darwin-arm64", using: :nounzip
      sha256 "fceebb814864c2d7eaf97f778692b1cf1a8bb19480bdebe08002a28876e9522d"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.14.1/memcore-darwin-amd64", using: :nounzip
      sha256 "b6abdd7fdbdeb73e3832e1abdca6ca71d26c73ee508f434a4d36d34d53258474"
      depends_on arch: :x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.14.1/memcore-linux-arm64-glibc", using: :nounzip
      sha256 "5fb070b32672ff5aa063902aa075ff7db9741f914088eaf56de9866c2c4e9b51"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.14.1/memcore-linux-amd64-glibc", using: :nounzip
      sha256 "e322731bab306fc98c9391d58ea409bdea7e4512adeb603a3bccc0206c95f1e8"
      depends_on arch: :x86_64
    end
  end

  def install
    bin.install Dir["memcore-*"].first => "memcore"
    chmod 0555, bin/"memcore"
  end

  def caveats
    <<~EOS
      To add the desktop application, run this after the installation and after each upgrade:
        memcore ui --install
    EOS
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/memcore version").split[1]
  end
end
