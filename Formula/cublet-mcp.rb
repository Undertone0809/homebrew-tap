class CubletMcp < Formula
  desc "Standalone zero-Electron macOS disk analyzer and local MCP cleaner kernel"
  homepage "https://cublet.cc/mcp-disk-cleaner/"
  version "0.7.2"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://downloads.cublet.cc/releases/0.7.2/arm64/cublet-cleaner-0.7.2-arm64.tar.gz"
      sha256 "6db29716ba41a712964fba38b3bd0ff7c6c96220fb0eed03842dc75b6a690300"
    end
    on_intel do
      url "https://downloads.cublet.cc/releases/0.7.2/x64/cublet-cleaner-0.7.2-x64.tar.gz"
      sha256 "4b5093b55006b1c13907877daaf66f29849b5daa1ef7b6324bacaa1d06706cc3"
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
