# typed: false
# frozen_string_literal: true

# Cdlock v0.1.1. The sha256s are the ones pinned in aflock-ai/cdlock's
# shim/release.json at the tag, which the release workflow reproduces byte for
# byte before it publishes. To check a binary's provenance as well, see
# https://github.com/aflock-ai/cdlock/blob/main/RELEASING.md#verify-a-release
class Cdlock < Formula
  desc "Secure-by-default CD: check deploy workflows, verify evidence, gate deploys"
  homepage "https://cdlock.dev"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/aflock-ai/cdlock/releases/download/v0.1.1/cdlock_darwin_arm64"
      sha256 "3ba229728b5ba7a883ef69c779ac2f8461c27719863203575d97f9f5d19654fa"
    end
    on_intel do
      url "https://github.com/aflock-ai/cdlock/releases/download/v0.1.1/cdlock_darwin_amd64"
      sha256 "3e2fa7243917c6e2edbe0d827eba01cf204f0c0aeae19968274dacc6e068780b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aflock-ai/cdlock/releases/download/v0.1.1/cdlock_linux_arm64"
      sha256 "eb333e134856e85e350db356af29f5b2627602018bfdf4ec6c980777e991c5ad"
    end
    on_intel do
      url "https://github.com/aflock-ai/cdlock/releases/download/v0.1.1/cdlock_linux_amd64"
      sha256 "c4747996daaf0cc029b25006ece00e36e00eb4b87996b130dfde5beab6bae0a9"
    end
  end

  def install
    bin.install Dir["cdlock_*"].first => "cdlock"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/cdlock version")
  end
end
