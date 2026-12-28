class SimpleIde < Formula
  desc "Small, fast desktop IDE: a file tree, terminals and a text editor"
  homepage "https://github.com/Dell-/simpleide"
  url "https://github.com/Dell-/simpleide/releases/download/v0.5.84/simple-ide-0.5.84-macos-aarch64.app.zip"
  version "0.5.84"
  sha256 "49cf5c0934fc6460e3aafd926f58a409ba192135c6a3fe755614c5d04fd087d6"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    # Homebrew may already stand in the archive's only folder, the app itself.
    app = File.directory?("Simple IDE.app") ? "Simple IDE.app/Contents" : "Contents"
    (prefix/"Simple IDE.app").install app
    bin.install_symlink prefix/"Simple IDE.app/Contents/MacOS/simple-ide"
  end

  def caveats
    <<~EOS
      If Applications holds an older Simple IDE.app, move it to the Trash first.
      To start Simple IDE from its icon, add it to Applications once:
        ln -sfn "#{opt_prefix}/Simple IDE.app" /Applications/
      Before you uninstall simple-ide, remove the icon:
        rm "/Applications/Simple IDE.app"
    EOS
  end

  test do
    assert_equal "simple-ide #{version}", shell_output("#{bin}/simple-ide --version").strip
  end
end
