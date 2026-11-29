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
      url "https://github.com/qso-graph/qso-graph-dxcluster/releases/download/v0.7.1/qg-dxc-0.7.1-macos-arm64.tar.gz"
      sha256 "db5586913be17213d4c39a6b0d48e2390f5333e280cc420e8108c788f719c8da"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/qso-graph/qso-graph-dxcluster/releases/download/v0.7.1/qg-dxc-0.7.1-linux-x86_64.tar.gz"
      sha256 "7a10d3186534cf25d8a7f7107d876722bc89a3eb740aa742caf86d839cad7346"
    end
    on_arm do
      url "https://github.com/qso-graph/qso-graph-dxcluster/releases/download/v0.7.1/qg-dxc-0.7.1-linux-arm64.tar.gz"
      sha256 "8a1cbf7d4041b9abed7621b8f3d2832882a10ed9b97a7956ddf93d1215ce1ab7"
    end
  end

  def install
    bin.install "qg-dxc"
  end

  test do
    assert_match "qg-dxc #{version}", shell_output("#{bin}/qg-dxc --version")
  end
end
