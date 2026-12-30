class DrupalTestRunner < Formula
  desc "Standalone Dockerized QA runner for Drupal modules (PHPUnit, PHPCS, PHPStan)"
  homepage "https://github.com/cballenar/dockerized-drupal-module-test-runner"
  url "https://github.com/cballenar/dockerized-drupal-module-test-runner/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "ad3f03ebae3e66c95e64730e936996847f70eb81d02b86b8a5949909ca20e00f"
  license "MIT"

  def install
    libexec.install "docker-compose.test.yml"
    bin.install "bin/drutest"
  end

  def caveats
    <<~EOS
      Requires Docker with the Compose plugin (`docker compose`) or `docker-compose`.
      Run `drutest --help` inside any Drupal module directory containing a composer.json.
    EOS
  end

  test do
    assert_match "drutest", shell_output("#{bin}/drutest --version")
    assert_match "Usage:", shell_output("#{bin}/drutest --help")
  end
end
