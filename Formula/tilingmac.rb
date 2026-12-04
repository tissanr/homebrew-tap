class Tilingmac < Formula
  desc "Automatic tiling for macOS with a main window, a stack and ten workspaces"
  homepage "https://github.com/tissanr/tiling-mac"
  url "https://github.com/tissanr/tiling-mac/archive/refs/tags/v0.3.3.tar.gz"
  sha256 "044e34f14e8659d28e2f4e5b4d90b93f4439d6f06fe32194b508dc9f61e35f77"
  license "MIT"

  depends_on macos: :ventura

  def install
    system "make", "app", "SWIFT_FLAGS=--disable-sandbox", "SIGN_IDENTITY=-"
    prefix.install ".build/TilingMac.app"

    # `tilingmac` signs the app with a local certificate, links it into ~/Applications and starts it.
    bin.install "scripts/tilingmac"
    inreplace bin/"tilingmac", "@APP@", "#{opt_prefix}/TilingMac.app"
  end

  def caveats
    <<~EOS
      Start TilingMac with:
        tilingmac

      On its first run, tilingmac creates the self-signed certificate
      "TilingMac Local Signing" in your login keychain and signs the app with it,
      so Accessibility access stays across updates. Grant access under
      System Settings → Privacy & Security → Accessibility.

      After `brew upgrade tilingmac`, quit TilingMac and run `tilingmac` once.
    EOS
  end

  test do
    app = prefix/"TilingMac.app/Contents"
    assert_predicate app/"MacOS/TilingMac", :executable?
    assert_path_exists app/"Resources/AppIcon.icns"
    assert_equal version.to_s,
      shell_output("/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' #{app}/Info.plist").strip
    system "codesign", "--verify", prefix/"TilingMac.app"
    refute_match "@APP@", (bin/"tilingmac").read
  end
end
