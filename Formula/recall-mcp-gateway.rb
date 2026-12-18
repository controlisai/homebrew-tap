# Homebrew formula for Recall MCP Gateway
# Tap: controlisai/tap
# Install: brew install controlisai/tap/recall-mcp-gateway
#
# To publish:
# 1. Build release binaries: make release
# 2. Create GitHub release and upload artifacts
# 3. Update SHA256 values below
# 4. Push to homebrew-tap repo

class RecallMcpGateway < Formula
  desc "MCP tool monitoring & governance gateway for AI agents"
  homepage "https://github.com/controlisai/recall-mcp-gateway"
  version "1.0.0-beta.11"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/controlisai/recall-mcp-gateway/releases/download/v1.0.0-beta.11/recall-mcp-gateway-darwin-arm64.tar.gz"
      sha256 "b9ec6f3bd181d6a463d7be4e74c62379da714eb208ed6ef692562c9b0969dae6"
    end
    on_intel do
      url "https://github.com/controlisai/recall-mcp-gateway/releases/download/v1.0.0-beta.11/recall-mcp-gateway-darwin-amd64.tar.gz"
      sha256 "0b1d5e36a9776badeed1591344ac770690eeb001c695830a5e44431a63a4093f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/controlisai/recall-mcp-gateway/releases/download/v1.0.0-beta.11/recall-mcp-gateway-linux-arm64.tar.gz"
      sha256 "cf853055579aae245803cc67bcb16ef8024a1b22ce50f3467342fdad215e0008"
    end
    on_intel do
      url "https://github.com/controlisai/recall-mcp-gateway/releases/download/v1.0.0-beta.11/recall-mcp-gateway-linux-amd64.tar.gz"
      sha256 "8fd5edcd9f3838241d055d188ecf9bb55ff420aae20ac22c6ec8d320fe513930"
    end
  end

  def install
    # Binary in tarball is platform-suffixed (e.g., recall-mcp-gateway-darwin-arm64)
    binary = Dir["recall-mcp-gateway-*"].first || "recall-mcp-gateway"
    bin.install binary => "recall-mcp-gateway"
  end

  post_install_steps do
    warn "Recall MCP Gateway installed!"
    warn "Quick start: recall-mcp-gateway --from-claude-config"
    warn "Dashboard:   http://localhost:8090/dashboard"
    warn "Docs:        https://controlis.ai/#/docs/deployment"
  end

  test do
    output = shell_output("#{bin}/recall-mcp-gateway --version")
    assert_match "recall-mcp-gateway", output
  end

  service do
    run [opt_bin/"recall-mcp-gateway", "--config", etc/"recall-mcp-gateway/config.yaml"]
    keep_alive true
    log_path var/"log/recall-mcp-gateway.log"
    error_log_path var/"log/recall-mcp-gateway-error.log"
  end
end
