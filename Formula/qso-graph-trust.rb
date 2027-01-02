# SPDX-License-Identifier: GPL-3.0-or-later
# QG Trust's qg-trust, from its GitHub release: the signed, notarized macOS program, or Linux's.
# Rewritten whole when a Release is published, so a change made here does not last.
class QsoGraphTrust < Formula
  desc "Sign and upload logs to LoTW, with the key in the OS credential store"
  homepage "https://github.com/qso-graph/qso-graph-trust"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Homebrew takes a url only inside on_arm or on_intel, never directly in on_macos (brew style).
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/qso-graph/qso-graph-trust/releases/download/v0.2.4/qg-trust-0.2.4-macos-arm64.tar.gz"
      sha256 "3cdd820d7b14a2449f87e364c1f574000f01c3f07cae81b0d038e9c47a374e9a"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/qso-graph/qso-graph-trust/releases/download/v0.2.4/qg-trust-0.2.4-linux-x86_64.tar.gz"
      sha256 "b93349d463a7d8f961061041571d034a0d76c19482b4dd864dca229120e2ff52"
    end
    on_arm do
      url "https://github.com/qso-graph/qso-graph-trust/releases/download/v0.2.4/qg-trust-0.2.4-linux-arm64.tar.gz"
      sha256 "c80edf4fff8bf4827744dfe649f1412dd8f96d0b7ff38c9fc245e52e4d6b7d31"
    end
  end

  def install
    bin.install "qg-trust"
    generate_completions_from_executable(bin/"qg-trust", "--completions")
  end

  test do
    assert_match "qg-trust #{version}", shell_output("#{bin}/qg-trust --version")
  end
end
