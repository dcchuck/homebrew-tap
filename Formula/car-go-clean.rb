class CarGoClean < Formula
  desc "Periodically cleans Rust project build artifacts and tracks reclaimed disk space"
  homepage "https://github.com/dcchuck/car-go-clean"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dcchuck/car-go-clean/releases/download/v0.5.0/car-go-clean-aarch64-apple-darwin.tar.xz"
      sha256 "6eb674dd394a6092f0937ee6685e28e65a6a8886f3b4bf38b1bbff7f6eb20839"
    end

    on_intel do
      url "https://github.com/dcchuck/car-go-clean/releases/download/v0.5.0/car-go-clean-x86_64-apple-darwin.tar.xz"
      sha256 "5b5c48074fdc0e9c331bbc171dee24065b384bc00b6b71a50c47a2901cdf9855"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dcchuck/car-go-clean/releases/download/v0.5.0/car-go-clean-aarch64-unknown-linux-musl.tar.xz"
      sha256 "2e3ff4f47abaaae6ecac4a3055cde375aebfa3524bad55a9a0672ba4c55ef09c"
    end

    on_intel do
      url "https://github.com/dcchuck/car-go-clean/releases/download/v0.5.0/car-go-clean-x86_64-unknown-linux-musl.tar.xz"
      sha256 "b30a63d0bc4a438f7747c3ff42648c92aa087deaea2f57ee59aadd6648f04fb7"
    end
  end

  def install
    bin.install "car-go-clean"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/car-go-clean version")
  end
end
