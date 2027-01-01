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
  version "1.2.1"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/controlisai/recall-mcp-gateway/releases/download/v1.2.1/recall-mcp-gateway-darwin-arm64.tar.gz"
      sha256 "1d2b7dd0b44a099d3a7679fe8bee09641c29ad376a479333e882101f2e2a744a"
    end
    on_intel do
      url "https://github.com/controlisai/recall-mcp-gateway/releases/download/v1.2.1/recall-mcp-gateway-darwin-amd64.tar.gz"
      sha256 "30ef62fc22d8eeb6bd1323361de1174cc435f5a5f4a1b59706bddf83e79055fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/controlisai/recall-mcp-gateway/releases/download/v1.2.1/recall-mcp-gateway-linux-arm64.tar.gz"
      sha256 "1c9ebf058e84f03c43d4e173910ccb65bd5ec8f44f0fffe2936cc8ff1a375bb6"
    end
    on_intel do
      url "https://github.com/controlisai/recall-mcp-gateway/releases/download/v1.2.1/recall-mcp-gateway-linux-amd64.tar.gz"
      sha256 "f7faef486ad8cae24ac0c3a41473f802f684070040160230ebdef77fad342ce5"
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
