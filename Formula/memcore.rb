class Memcore < Formula
  desc "Long-term memory for coding agents"
  homepage "https://memco.re"
  version "0.22.0"

  on_macos do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.22.0/memcore-darwin-arm64", using: :nounzip
      sha256 "d0b9ef770b3a5dab9aabbf654cd5e1292f3d8f8a74173099aa389c790643ea91"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.22.0/memcore-darwin-amd64", using: :nounzip
      sha256 "1171de12c190334a6d61db80f326838522cfc71976f991f5a205fb59c26b7bbf"
      depends_on arch: :x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.22.0/memcore-linux-arm64", using: :nounzip
      sha256 "199e1b9577dad7f537f86039c30c2ebf9670e25ebdc06d040954fedff86ea641"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.22.0/memcore-linux-amd64", using: :nounzip
      sha256 "35b91c72cfdab336895061f71884f08ea7608a8634b35f1517404bfa977c0352"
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
