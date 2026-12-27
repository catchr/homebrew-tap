class Catchr < Formula
  desc "Query marketing data with the Catchr API"
  homepage "https://docs.catchr.io/api/"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/catchr/catchr-cli/releases/download/v0.1.0/catchr-0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "7752799de3a48b9d72e526d668dd4dd9fbde909658416bfcc03e5f580d2394e7"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/catchr/catchr-cli/releases/download/v0.1.0/catchr-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "d5e8b2efbab17f2a92dd7f9f85768d369eab8270e7713ada72b4b6ccda3a33ae"
  end

  def install
    bin.install "catchr"
  end

  test do
    assert_equal "catchr-cli #{version}", shell_output("#{bin}/catchr --version").strip
  end
end
