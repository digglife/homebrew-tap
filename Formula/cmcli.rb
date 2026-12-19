class Cmcli < Formula
  desc "CLI for the Classmethod Members API (CMAPI)"
  homepage "https://github.com/digglife/cmcli"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/digglife/cmcli/releases/download/v0.2.0/cmcli_0.2.0_darwin_arm64.tar.gz"
      sha256 "f60b5f7b307f578093ab7e307278bee0a070ce9bd636ffefb7f073fa36281dd4"
    end
    on_intel do
      url "https://github.com/digglife/cmcli/releases/download/v0.2.0/cmcli_0.2.0_darwin_amd64.tar.gz"
      sha256 "534affe8f93f6fa75e823034e31d91ff99401f45606638b9e2e311b5e2b3b18d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/digglife/cmcli/releases/download/v0.2.0/cmcli_0.2.0_linux_arm64.tar.gz"
      sha256 "1aee539c51b75136bfc725b750da671196bbdead482d75b3e5c2dd979d8f6957"
    end
    on_intel do
      url "https://github.com/digglife/cmcli/releases/download/v0.2.0/cmcli_0.2.0_linux_amd64.tar.gz"
      sha256 "95c5a226cdf89f22252feb315d64a94598dddf9e4aa725e5544a3315c171662f"
    end
  end

  def install
    bin.install "cmcli"
    doc.install "LICENSE", "README.md"
  end

  test do
    assert_match "cmcli version #{version}", shell_output("#{bin}/cmcli --version")
  end
end
