# Generated with JReleaser 1.27.0 at 2026-11-30T21:28:01.056786-06:00

class Jstarter < Formula
  desc "Java and Jakarta EE project starter by Flow Logix"
  homepage "https://docs.flowlogix.com/jstarter-cli"
  version "0.6.1"
  license "Apache-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.1/jstarter-0.6.1-linux-aarch64.zip"
    sha256 "7ac8a57cfa802f13f20618cbec882bc18336f1c92e0297a124d529248f5b8ab5"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.1/jstarter-0.6.1-linux-x86_64.zip"
    sha256 "3dffefcb6066822ea0a8a9e097466a1d6e10d5fe839ad9276d9f7c40b3fddcd5"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.1/jstarter-0.6.1-osx-aarch64.zip"
    sha256 "cb811bd0e904b627d48868bbe8ba71b7d3513622c8e691c479b27ca6aac8da06"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/jstarter" => "jstarter"
  end

  test do
    output = shell_output("#{bin}/jstarter --version")
    assert_match "0.6.1", output
  end
end
