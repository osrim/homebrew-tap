class Balai < Formula
  desc "Cleans up what software development leaves on a developer's Mac"
  homepage "https://github.com/osrim/balai"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/osrim/balai/releases/download/v0.1.0/balai-aarch64-apple-darwin.tar.gz"
      sha256 "601d0851852152157f76267390652e3e212150a2cf8825fcd67061cea8d379a2"
    else
      url "https://github.com/osrim/balai/releases/download/v0.1.0/balai-x86_64-apple-darwin.tar.gz"
      sha256 "e48d1821cf07bb53477251879bd12694e4accd33a85ee3c842fa2723e781ec63"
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
