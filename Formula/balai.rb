class Balai < Formula
  desc "Cleans up what software development leaves on a developer's Mac"
  homepage "https://github.com/osrim/balai"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/osrim/balai/releases/download/v0.2.0/balai-aarch64-apple-darwin.tar.gz"
      sha256 "58b88536ebb42c668e7a40fd9def2d970d97aa7b9bc82467ba5ab3ca2ccb7e01"
    else
      url "https://github.com/osrim/balai/releases/download/v0.2.0/balai-x86_64-apple-darwin.tar.gz"
      sha256 "02805e028932aee33414b9e62affd368b2ef5663821544cc8e2948eb2f393370"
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
