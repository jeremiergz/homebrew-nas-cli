class NasCli < Formula
  version "v26.12.8"
  desc "CLI application for managing my NAS."
  homepage "https://github.com/jeremiergz/nas-cli"
  head "https://github.com/jeremiergz/nas-cli.git"
  license "Apache-2.0"
  conflicts_with "nas-cli"

  if Hardware::CPU.intel?
    url "https://github.com/jeremiergz/nas-cli/releases/download/#{version}/nas-cli-darwin-amd64"
    sha256 "b83a72d2bb3b88492ad3035f877fa9c9c6ba36c452db47f968ec34822ef636e4"
  end
  if Hardware::CPU.arm?
    url "https://github.com/jeremiergz/nas-cli/releases/download/#{version}/nas-cli-darwin-arm64"
    sha256 "560504c828a554518c70b28188ba199dd30e8f4667d90483ea9be7fcfd994e9a"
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
