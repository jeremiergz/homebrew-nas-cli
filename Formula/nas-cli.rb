class NasCli < Formula
  version "v26.12.10"
  desc "CLI application for managing my NAS."
  homepage "https://github.com/jeremiergz/nas-cli"
  head "https://github.com/jeremiergz/nas-cli.git"
  license "Apache-2.0"
  conflicts_with "nas-cli"

  if Hardware::CPU.intel?
    url "https://github.com/jeremiergz/nas-cli/releases/download/#{version}/nas-cli-darwin-amd64"
    sha256 "b197f60199d461fa92037728b514ca60bca78d6663ca3db1bdf00627572d49e5"
  end
  if Hardware::CPU.arm?
    url "https://github.com/jeremiergz/nas-cli/releases/download/#{version}/nas-cli-darwin-arm64"
    sha256 "566ac280382955d887fe75a5a45060a7dc47305ebc829afd8a18828898ff1f8c"
  end

  def install
    if Hardware::CPU.intel?
      bin.install "nas-cli-darwin-amd64" => "nas"
    end
    if Hardware::CPU.arm?
      bin.install "nas-cli-darwin-arm64" => "nas"
    end
  end

  test do
    system "#{bin}/nas version"
  end
end
