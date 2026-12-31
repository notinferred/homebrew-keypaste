class Keypaste < Formula
  desc "Password vault that gives AI agents a secret only when you allow it"
  homepage "https://keypaste.com/"
  # Apple silicon's archive is the formula's own url, since an on_macos block may hold none; on_intel and on_linux
  # name the others. It names the version itself, as Ruby reads #{version} here before the version line sets it.
  url "https://dl.keypaste.com/v1.1.2/keypaste-1.1.2-osx-arm64.tar.gz"
  version "1.1.2"
  sha256 "0d10303c811ba8fb4912cdeaa346b2aefb847e10ccbc0eb15e8fc56243fdf5d2"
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
      sha256 "b70c22c19dee332d02efd2f7e4dd34a256e38b2c2a7d3ca8bb4de21f89566ee1"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.keypaste.com/v#{version}/keypaste-#{version}-linux-x64.tar.gz"
      sha256 "3e1131fe9b1589d467205fe06ce4e481e2a9f2506c31d6c0ba966e2ee26114a2"
    end

    on_arm do
      url "https://dl.keypaste.com/v#{version}/keypaste-#{version}-linux-arm64.tar.gz"
      sha256 "3de5cf96f941012e488b3f87ca3ed7593ef581504efde5f40877d9b533c99597"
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
