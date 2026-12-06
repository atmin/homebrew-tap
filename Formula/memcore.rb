class Memcore < Formula
  desc "Long-term memory for coding agents"
  homepage "https://memco.re"
  version "0.20.0"

  on_macos do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.20.0/memcore-darwin-arm64", using: :nounzip
      sha256 "80daccae9695bde31d9a596b3d417bdb2060616b6c13403700e3d80ed511472c"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.20.0/memcore-darwin-amd64", using: :nounzip
      sha256 "f55c9a1c6e7bd8eb4d39ab9213ce349db04e49d0925f73830cb9330b39247ad3"
      depends_on arch: :x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.20.0/memcore-linux-arm64", using: :nounzip
      sha256 "9ae2ccb48e5a9977e96d8841f5ac867cdde2bda406039c2518296be0e356dcc1"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.20.0/memcore-linux-amd64", using: :nounzip
      sha256 "da7097d5b91e5955df9eecbfa48a6c636ad18fefea64a24223e58b7d7b0c4a3a"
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
