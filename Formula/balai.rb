class Balai < Formula
  desc "Cleans up what software development leaves on a developer's Mac"
  homepage "https://github.com/osrim/balai"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/osrim/balai/releases/download/v0.3.0/balai-aarch64-apple-darwin.tar.gz"
      sha256 "ae6070067aae010082bec58690dc537f5f3e8e29a4bccccff61b3ac3f968b665"
    else
      url "https://github.com/osrim/balai/releases/download/v0.3.0/balai-x86_64-apple-darwin.tar.gz"
      sha256 "96b3ce8b57618183c90a0fc430449a54505be6954b287e1013b2f3b8980bcb6f"
    end
  end

  def install
    bin.install "balai"
    generate_completions_from_executable(bin/"balai", "completion")
  end

  test do
    assert_equal "balai #{version}\n", shell_output("#{bin}/balai --version")
  end
end
