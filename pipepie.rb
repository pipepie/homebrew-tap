class Pipepie < Formula
  desc "Self-hosted encrypted tunnel for webhooks, AI pipelines, and local development"
  homepage "https://github.com/pipepie/pipepie"
  version "0.3.1"
  license "AGPL-3.0"

  on_macos do
    on_intel do
      url "https://github.com/pipepie/pipepie/releases/download/v0.3.1/pie_darwin_amd64.tar.gz"
      sha256 "9132e73f413c592bf58d9c46699e62c05b5778a965c7dc664472c69a97d1a054"
    end
    on_arm do
      url "https://github.com/pipepie/pipepie/releases/download/v0.3.1/pie_darwin_arm64.tar.gz"
      sha256 "cd00499b05912ce9fd99ada82f4e89e9c7a1eb9d87564153d9001bab95c72556"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pipepie/pipepie/releases/download/v0.3.1/pie_linux_amd64.tar.gz"
      sha256 "d5598bbe5efe653a9cd86463c312414585aaa2f24507d1cde3ce66d1b87644c6"
    end
    on_arm do
      url "https://github.com/pipepie/pipepie/releases/download/v0.3.1/pie_linux_arm64.tar.gz"
      sha256 "d2a52d6139207423889f6ca7b7eb052d027f57185383027f3b5fa193a1d2c4eb"
    end
  end

  def install
    bin.install "pie"
  end

  test do
    system "#{bin}/pie", "version"
  end
end
