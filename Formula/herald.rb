class Herald < Formula
  desc "Bounded, human-gated messaging between agent sessions running under herdr"
  homepage "https://github.com/budhash/herald"
  url "https://github.com/budhash/herald/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "24fd505418a926e22d4b45e6e203fc9e21c137f185b237eab81cc4a184f7a9d7"
  version "1.1.0"
  license "Apache-2.0"

  depends_on "jq"

  def install
    bin.install "herald"
  end

  def caveats
    <<~EOS
      herald talks through herdr, which Homebrew does not install for you:
        https://github.com/herdrdev/herdr

      Install the companion agent skill with:
        herald skill install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/herald --version")
  end
end
