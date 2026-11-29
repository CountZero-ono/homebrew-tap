class Neuromancer < Formula
  desc "Zero-dependency Python 3 statusline HUD for Antigravity CLI and Claude Code"
  homepage "https://count-zero.org/neuromancer"
  url "https://github.com/CountZero-ono/neuromancer/archive/refs/tags/v1.6.0.tar.gz"
  sha256 "539588a29255ecdc4fd6cf0d701c569fe58b1e2d84a8b0e1a4a7b35d3cf1d075"
  license "MIT"

  def install
    bin.install "status.py" => "neuromancer-status"
  end

  def caveats
    <<~EOS
      Point your CLI statusLine command to:
        #{opt_bin}/neuromancer-status

      Antigravity CLI (~/.gemini/antigravity-cli/settings.json):
        "statusLine": { "command": "#{opt_bin}/neuromancer-status", "enabled": true }

      Claude Code (~/.claude/settings.json):
        "statusLine": { "type": "command", "command": "#{opt_bin}/neuromancer-status" }

      Optional icon themes:
        export NEUROMANCER_ICONS="unicode"  # default (or "nerd" / "ascii")
    EOS
  end

  test do
    payload = '{"terminal_width":120,"model":{"display_name":"Gemini 4 Neon"},"context_window":{"remaining_percentage":80,"context_window_size":1000000}}'
    out = pipe_output("#{bin}/neuromancer-status", payload)
    assert_match "Gemini 4 Neon", out
    assert_match "CTX", out
  end
end
