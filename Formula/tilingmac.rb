class Tilingmac < Formula
  desc "Automatic tiling for macOS with a main window, a stack and ten workspaces"
  homepage "https://github.com/tissanr/tiling-mac"
  url "https://github.com/tissanr/tiling-mac/archive/refs/tags/v0.3.6.tar.gz"
  sha256 "a1a6dd3eee07fa454107b4129717f91672142706c12e293f262b2eb4cecdb858"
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
