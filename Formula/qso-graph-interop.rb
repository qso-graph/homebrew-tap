# SPDX-License-Identifier: GPL-3.0-or-later
# QG Interop's qg-interop, from its GitHub release: the signed, notarized macOS program, or Linux's.
# Rewritten whole when a Release is published, so a change made here does not last.
class QsoGraphInterop < Formula
  desc "Listen to, decode and simulate WSJT-X, N1MM Logger+ and fldigi messages"
  homepage "https://github.com/qso-graph/qso-graph-interop"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Homebrew takes a url only inside on_arm or on_intel, never directly in on_macos (brew style).
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/qso-graph/qso-graph-interop/releases/download/v0.3.0/qg-interop-0.3.0-macos-arm64.tar.gz"
      sha256 "22749ca71b257955679b5e65ae523dcca35ebddb1985f9300b93a6dd73d7b49b"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/qso-graph/qso-graph-interop/releases/download/v0.3.0/qg-interop-0.3.0-linux-x86_64.tar.gz"
      sha256 "6ff01faaeb1a0b88363d41eda586097f824991c5c72ae898f45a9d297a75cecd"
    end
    on_arm do
      url "https://github.com/qso-graph/qso-graph-interop/releases/download/v0.3.0/qg-interop-0.3.0-linux-arm64.tar.gz"
      sha256 "56d1a5f85a4c72baf9335de107912cbe1c9d9bb211d1d6f2f9e97aa59c730b1c"
    end
  end

  def install
    bin.install "qg-interop"
  end

  test do
    assert_match "qg-interop #{version}", shell_output("#{bin}/qg-interop --version")
  end
end
