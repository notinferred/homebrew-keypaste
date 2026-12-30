class Keypaste < Formula
  desc "Password vault that gives AI agents a secret only when you allow it"
  homepage "https://keypaste.com/"
  # Apple silicon's archive is the formula's own url, since an on_macos block may hold none; on_intel and on_linux
  # name the others. It names the version itself, as Ruby reads #{version} here before the version line sets it.
  url "https://dl.keypaste.com/v1.1.1/keypaste-1.1.1-osx-arm64.tar.gz"
  version "1.1.1"
  sha256 "d5192ddb8a29339d232d7a5fd0576d3be0bf52603b18199152635d28cfbc8a6d"
  license "AGPL-3.0-only"

  livecheck do
    url "https://dl.keypaste.com/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  on_macos do
    depends_on macos: :sequoia

    on_intel do
      url "https://dl.keypaste.com/v#{version}/keypaste-#{version}-osx-x64.tar.gz"
      sha256 "e68d3ff220569b0413a5b07b65e94e49ed73480f8e986043cacdf756c72269d9"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.keypaste.com/v#{version}/keypaste-#{version}-linux-x64.tar.gz"
      sha256 "fea1e4afd4759f48d9ae196ea90a4da3cc03a22a69b2e3a48ea6d0807a0f5208"
    end

    on_arm do
      url "https://dl.keypaste.com/v#{version}/keypaste-#{version}-linux-arm64.tar.gz"
      sha256 "10dd63e1d4d170ebba1667bef7672849f2d9d80d874706be0aa7c9dc84cecf87"
    end
  end

  def install
    # libargon2 must sit beside keypaste, and a library in bin would be linked onto PATH.
    libexec.install "keypaste"
    libexec.install Dir["libargon2*"]
    bin.install_symlink libexec/"keypaste"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~EOS
      To remove all of keypaste, run `keypaste uninstall`: it takes keypaste out of your AI tools
      and your browsers and runs this formula's uninstall itself. `brew uninstall keypaste` alone
      leaves those. Your vaults stay.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keypaste --version")
  end
end
