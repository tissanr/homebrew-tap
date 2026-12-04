class Tilingmac < Formula
  desc "Automatic tiling for macOS with a main window, a stack and ten workspaces"
  homepage "https://github.com/tissanr/tiling-mac"
  url "https://github.com/tissanr/tiling-mac/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "96681f6361de4172147cc98ab064635e0904b5fe864ad12eede49ae11a6912f1"
  license "MIT"

  depends_on macos: :ventura

  def install
    system "make", "app", "SWIFT_FLAGS=--disable-sandbox", "SIGN_IDENTITY=-"
    prefix.install ".build/TilingMac.app"

    # `tilingmac` starts the app. The first run links it into ~/Applications (Finder, Spotlight,
    # login items). That cannot happen during `brew install`, whose sandbox blocks writes to $HOME.
    (bin/"tilingmac").write <<~SH
      #!/bin/sh
      app="#{opt_prefix}/TilingMac.app"
      link="$HOME/Applications/TilingMac.app"
      if [ ! -e "$link" ]; then
        mkdir -p "$HOME/Applications" && ln -sfn "$app" "$link" &&
          /System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$link" >/dev/null 2>&1
      fi
      exec /usr/bin/open -a "$app" "$@"
    SH
  end

  def caveats
    <<~EOS
      Start TilingMac with:
        tilingmac

      The first run links TilingMac.app into ~/Applications. Grant access under
      System Settings → Privacy & Security → Accessibility.

      The app is built locally without a Developer ID, so macOS asks for this
      access again after every upgrade: remove the old TilingMac entry from the
      list and add the app again. Quit TilingMac before `brew upgrade`.
    EOS
  end

  test do
    app = prefix/"TilingMac.app/Contents"
    assert_predicate app/"MacOS/TilingMac", :executable?
    assert_path_exists app/"Resources/AppIcon.icns"
    assert_equal version.to_s,
      shell_output("/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' #{app}/Info.plist").strip
    system "codesign", "--verify", prefix/"TilingMac.app"
  end
end
