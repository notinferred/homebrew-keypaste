class Keypaste < Formula
  desc "Password vault that gives AI agents a secret only when you allow it"
  homepage "https://keypaste.com/"
  # Apple silicon's archive is the formula's own url, since an on_macos block may hold none; on_intel and on_linux
  # name the others. It names the version itself, as Ruby reads #{version} here before the version line sets it.
  url "https://dl.keypaste.com/v1.1.0/keypaste-1.1.0-osx-arm64.tar.gz"
  version "1.1.0"
  sha256 "bdd6a9274b2e2727cc9e3110f569fba921f97cfdc410123e10912fe54e1381b8"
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
      sha256 "3c4e18608c4c8e666dd501a368721712ecc92cd545c319cd3579101ef7ff3b71"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.keypaste.com/v#{version}/keypaste-#{version}-linux-x64.tar.gz"
      sha256 "6429837f59f1d93dbdd690bf3641f7b851fc27158ec6605ae822aa8ab75198d8"
    end

    on_arm do
      url "https://dl.keypaste.com/v#{version}/keypaste-#{version}-linux-arm64.tar.gz"
      sha256 "f97cec671c00064ae2bdebf40df21fa6df2c0fe2dbc7dc815a32c28f697e88a6"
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
