# Generated with JReleaser 1.27.0 at 2026-12-05T02:26:51.217928-06:00

class Jstarter < Formula
  desc "Java and Jakarta EE project starter by Flow Logix"
  homepage "https://docs.flowlogix.com/jstarter-cli"
  version "0.6.3"
  license "Apache-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.3/jstarter-0.6.3-linux-aarch64.zip"
    sha256 "d94edb03fb84bde88bb7a9b03e32adf115be3cd8f7a51a2a80aac6666669aa40"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.3/jstarter-0.6.3-linux-x86_64.zip"
    sha256 "9b060ebb81a13bda99a426647578d40ce078e92df4ab3461a431f9244cd0069c"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.3/jstarter-0.6.3-osx-aarch64.zip"
    sha256 "b92edf5759cbfd72a0e5b62b24396f95523ed0a07d8fad5048ca07fa237a1ef3"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/jstarter" => "jstarter"
  end

  test do
    output = shell_output("#{bin}/jstarter --version")
    assert_match "0.6.3", output
  end
end
