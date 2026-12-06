class NiksiAlpha < Formula
  desc "Install, review, and share agent skills (alpha channel)"
  homepage "https://github.com/osrim/niksi"
  version "0.5.2"
  license "MIT"

  depends_on "git"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/osrim/niksi/releases/download/v0.5.2/niksi-darwin-arm64.tar.gz"
      sha256 "6a47606f424026b026cd69ae065947badae54b100a7781e6e47e08ad89da8765"
    else
      url "https://github.com/osrim/niksi/releases/download/v0.5.2/niksi-darwin-x64.tar.gz"
      sha256 "c869cbf241deb0d9570a3b5e3febcec210e4a528994e111674d3e8beb91f64b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/osrim/niksi/releases/download/v0.5.2/niksi-linux-arm64.tar.gz"
      sha256 "7f76790da1a5787fbe8c71678ea03bb2de184830d8f5f596d451389dfc8a487a"
    else
      url "https://github.com/osrim/niksi/releases/download/v0.5.2/niksi-linux-x64.tar.gz"
      sha256 "485818b888180ce5964fc73c8ede7c13009ab51f110cd9f70d972e962b168eb3"
    end
  end

  conflicts_with "osrim/tap/niksi", because: "both install the nik command"

  def install
    bin.install "nik"
    generate_completions_from_executable(bin/"nik", "completion")
  end

  def caveats
    <<~EOS
      niksi-alpha follows every niksi release, alphas included.
      To go back to stable releases:
        brew uninstall niksi-alpha && brew install osrim/tap/niksi
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nik --version")
  end
end
