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
  version "1.0.0-beta.10"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/controlisai/recall-mcp-gateway/releases/download/v1.0.0-beta.10/recall-mcp-gateway-darwin-arm64.tar.gz"
      sha256 "2a15f98477496b27fdc266a9fca825b4566e46ea96ad6e2d346afaed6cd286af"
    end
    on_intel do
      url "https://github.com/controlisai/recall-mcp-gateway/releases/download/v1.0.0-beta.10/recall-mcp-gateway-darwin-amd64.tar.gz"
      sha256 "1e0b68a6bcb7c60acdd6c25e4540fab30e07803c6baeb3fc2500903e1a435d40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/controlisai/recall-mcp-gateway/releases/download/v1.0.0-beta.10/recall-mcp-gateway-linux-arm64.tar.gz"
      sha256 "19dccb48efcdf3db477bb43dfd6ff196a95be1f73025e1bf1a6640e9d0828fc1"
    end
    on_intel do
      url "https://github.com/controlisai/recall-mcp-gateway/releases/download/v1.0.0-beta.10/recall-mcp-gateway-linux-amd64.tar.gz"
      sha256 "81da67eda7163213343c60c8f88f8675ae6db5ffd6b4b1dc833f06d4428bea0b"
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
