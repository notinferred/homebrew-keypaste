class Keypaste < Formula
  desc "Password vault that gives AI agents a secret only when you allow it"
  homepage "https://keypaste.com/"
  # macOS's archive is the formula's own url, since an on_macos block may hold none; on_linux names Linux's. It names
  # the version itself, as Ruby reads #{version} here before the version line below sets it.
  url "https://dl.keypaste.com/v1.0.2/keypaste-1.0.2-osx-arm64.tar.gz"
  version "1.0.2"
  sha256 "17ae8bb4f1452bb6b64fa48ef0696ced154c30478e0127e8ef6f69c043f662e5"
  license "AGPL-3.0-only"

  livecheck do
    url "https://dl.keypaste.com/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
  end

  on_linux do
    on_intel do
      url "https://dl.keypaste.com/v#{version}/keypaste-#{version}-linux-x64.tar.gz"
      sha256 "c3d462ddb481309952d419fb98263c5efd521f994551b4cae1dd28ba1b85e234"
    end

    on_arm do
      url "https://dl.keypaste.com/v#{version}/keypaste-#{version}-linux-arm64.tar.gz"
      sha256 "cf4665f1d99ac5bd885fe46aa81770bf9d2fdee4b4fc986838c03933c967e9b9"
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
      Before `brew uninstall keypaste`, run `keypaste uninstall` to take keypaste out of your
      AI tools and your browsers. Your vaults and ~/.keypaste stay.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keypaste --version")
  end
end
