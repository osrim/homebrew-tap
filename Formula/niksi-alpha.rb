class NiksiAlpha < Formula
  desc "Install, review, and share agent skills (alpha channel)"
  homepage "https://github.com/osrim/niksi"
  version "0.5.1"
  license "MIT"

  depends_on "git"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/osrim/niksi/releases/download/v0.5.1/niksi-darwin-arm64.tar.gz"
      sha256 "15eb7ec58be70aa389e9512d26a2abc4ec6f446d0fd74b3a2eea33a9e8ef9285"
    else
      url "https://github.com/osrim/niksi/releases/download/v0.5.1/niksi-darwin-x64.tar.gz"
      sha256 "7d1f303f22eeb4559207e993eec3fbba363f3b1cbbc4846e5991bd24ce0740ba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/osrim/niksi/releases/download/v0.5.1/niksi-linux-arm64.tar.gz"
      sha256 "52de5f9bf4debe2e6b47c1078c802ba2ec5e8d75c19cb87457ed58e734ef09bd"
    else
      url "https://github.com/osrim/niksi/releases/download/v0.5.1/niksi-linux-x64.tar.gz"
      sha256 "ea63d9a1900f08dc1a6f058850d4560ad0fb4dd0a35951806fefb30e636d7e8a"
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
