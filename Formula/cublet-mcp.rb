class CubletMcp < Formula
  desc "Standalone zero-Electron macOS disk analyzer and local MCP cleaner kernel"
  homepage "https://cublet.cc/mcp-disk-cleaner/"
  version "0.8.1"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://downloads.cublet.cc/releases/0.8.1/arm64/cublet-cleaner-0.8.1-arm64.tar.gz"
      sha256 "1795276e0ce112d408d7ccb028e5e1f54f12a2c063cf047a8102124431284d9e"
    end
    on_intel do
      url "https://downloads.cublet.cc/releases/0.8.1/x64/cublet-cleaner-0.8.1-x64.tar.gz"
      sha256 "9ef79514a1b5f877b7d4b99fe9ea0b7406eb57500db8a29a30cddc4b3c40ae7e"
    end
  end

  def install
    bin.install "bin/cublet-cleaner"
    bin.install_symlink "cublet-cleaner" => "cublet-mcp"
    (share/"cublet").install Dir["share/cublet/*"]
    doc.install "LICENSE"
    doc.install "THIRD_PARTY_NOTICES.txt" if File.exist?("THIRD_PARTY_NOTICES.txt")
  end

  def caveats
    <<~EOS
      Run diagnostics and print MCP setup for Claude Code, Codex, or Cursor:
        cublet-cleaner --doctor
        cublet-cleaner --install-skill
        cublet-cleaner --print-config codex --allow-cleanup

      To switch deletion disposition without the desktop app (local CLI only):
        cublet-cleaner --set-disposition permanent
        cublet-cleaner --set-disposition trash
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cublet-cleaner --mcp-version").strip
    assert_match "share/cublet/skills/cublet", shell_output("#{bin}/cublet-cleaner --skill-path").strip
  end
end
