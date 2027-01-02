# SPDX-License-Identifier: GPL-3.0-or-later
# QG DX Cluster's qg-dxc, from its GitHub release: the signed, notarized macOS program, or Linux's.
# Rewritten whole when a Release is published, so a change made here does not last.
class QsoGraphDxcluster < Formula
  desc "Watch DX cluster and Reverse Beacon Network spots in one live terminal list"
  homepage "https://github.com/qso-graph/qso-graph-dxcluster"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Homebrew takes a url only inside on_arm or on_intel, never directly in on_macos (brew style).
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/qso-graph/qso-graph-dxcluster/releases/download/v0.7.2/qg-dxc-0.7.2-macos-arm64.tar.gz"
      sha256 "5a83a9fa43edd33b6d349a7f8a24198b1e9ef792c508c0cd935d98f18997ce57"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/qso-graph/qso-graph-dxcluster/releases/download/v0.7.2/qg-dxc-0.7.2-linux-x86_64.tar.gz"
      sha256 "4afe5b182350c15b4fd4e1e7a0b45f8b97382ee4c0fc1f437e88d796a65b707c"
    end
    on_arm do
      url "https://github.com/qso-graph/qso-graph-dxcluster/releases/download/v0.7.2/qg-dxc-0.7.2-linux-arm64.tar.gz"
      sha256 "b1cf4859063a66293780bb43dbefe0ef91bea6015054bb30d5624216895c47c2"
    end
  end

  def install
    bin.install "qg-dxc"
  end

  test do
    assert_match "qg-dxc #{version}", shell_output("#{bin}/qg-dxc --version")
  end
end
