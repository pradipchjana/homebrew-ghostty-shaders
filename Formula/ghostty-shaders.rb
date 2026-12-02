class GhosttyShaders < Formula
  desc "Keyboard-driven GLSL shader picker and preview for Ghostty"
  homepage "https://github.com/pradipchjana/ghostty-shaders"
  url "https://github.com/pradipchjana/ghostty-shaders.git",
      tag: "v0.1.1",
      revision: "c3210554d610513c771549ffef6051dc70dfb043"
  version "0.1.1"
  revision 1
  license "MIT"

  depends_on "python@3.14"
  depends_on macos: :sonoma

  def install
    libexec.install "ghostty-shaders", "preview.py", "shader_library.py", "shader_renderer.py"
    libexec.install "shaders"
    (bin/"ghostty-shaders").write <<~SH
      #!/bin/bash
      exec "#{Formula['python@3.14'].opt_bin}/python3.14" "#{libexec}/ghostty-shaders" "$@"
    SH
    chmod 0755, bin/"ghostty-shaders"
  end

  def caveats
    "Ghostty must be installed separately. Run this command inside Ghostty."
  end

  test do
    output = shell_output("#{bin}/ghostty-shaders --help")
    assert_match "Keyboard-driven shader picker", output
    assert_match "--off", output
  end
end
