class Memcore < Formula
  desc "Long-term memory for coding agents"
  homepage "https://memco.re"
  version "0.21.0"

  on_macos do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.21.0/memcore-darwin-arm64", using: :nounzip
      sha256 "99ad740fa7a4d4f9fc8fc34219a553cc208e396d1b6e55c8f4bbe261930f1e1d"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.21.0/memcore-darwin-amd64", using: :nounzip
      sha256 "d4f2edea22cd8b4dd14ac01bf0702fb55f7732515319de9b4f63cba236ffdea3"
      depends_on arch: :x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.21.0/memcore-linux-arm64", using: :nounzip
      sha256 "d9bcc81b1f7d9472a885d71eec5ebccc6b461071b04118952da0a114a569f07a"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.21.0/memcore-linux-amd64", using: :nounzip
      sha256 "41ea3c8a7353b2f35f9976ef602f55b8f94ab8542ac9b82cc37800e10346361d"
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
