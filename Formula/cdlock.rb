# typed: false
# frozen_string_literal: true

# Cdlock v0.1.2. The sha256s are the ones pinned in aflock-ai/cdlock's
# shim/release.json at the tag, which the release workflow reproduces byte for
# byte before it publishes. To check a binary's provenance as well, see
# https://github.com/aflock-ai/cdlock/blob/main/RELEASING.md#verify-a-release
class Cdlock < Formula
  desc "Secure-by-default CD: check deploy workflows, verify evidence, gate deploys"
  homepage "https://cdlock.dev"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/aflock-ai/cdlock/releases/download/v0.1.2/cdlock_darwin_arm64"
      sha256 "66a3d6b335bc8cd58eaad82e51266530c27e9573434923b1afcf7e2c1756a6f2"
    end
    on_intel do
      url "https://github.com/aflock-ai/cdlock/releases/download/v0.1.2/cdlock_darwin_amd64"
      sha256 "68be45c5d6e2260c31d2b2e71a46e95590416dc9afcb80a746a0779e458943b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aflock-ai/cdlock/releases/download/v0.1.2/cdlock_linux_arm64"
      sha256 "fd0b4c6b71592067b0c70201b78bf7ef8b9c2bb067cc6ef0759e404e07e93c4c"
    end
    on_intel do
      url "https://github.com/aflock-ai/cdlock/releases/download/v0.1.2/cdlock_linux_amd64"
      sha256 "55fc3c9e7eaff6425167ac54e4f01151525b5e38b0d1b210f131db8265cabcc5"
    end
  end

  def install
    bin.install Dir["cdlock_*"].first => "cdlock"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/cdlock version")
  end
end
