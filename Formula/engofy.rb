# frozen_string_literal: true

# The engofy command-line program.
class Engofy < Formula
  desc "Dictionary, cards and reading from engofy.com in the terminal"
  homepage "https://engofy.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.engofy.com/cli/v0.1.0/engofy-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "19921b011e93f49141e9d54fa81c5526a32b0aaec9982419c1f0f27f3d658907"
    end
    on_intel do
      url "https://dl.engofy.com/cli/v0.1.0/engofy-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "f92133219a64a1fc08ee151f015ca6b7be8a18e92db788db88c146a7554d54f8"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.engofy.com/cli/v0.1.0/engofy-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9bbbb523f25224b3cc4728c97c4d650b8456cf64da67a04e186b62e42737de4d"
    end
    on_intel do
      url "https://dl.engofy.com/cli/v0.1.0/engofy-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8100c13e1f03606a02bed5a03a176a52b7baa812734f209465e02f9d0f44e10a"
    end
  end

  def install
    bin.install "engofy"
    prefix.install "LICENSE", "THIRD-PARTY-LICENSES", "RUST-STD-COPYRIGHT.html"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/engofy --version")
  end
end
