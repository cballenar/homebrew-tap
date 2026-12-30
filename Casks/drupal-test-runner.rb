cask "drupal-test-runner" do
  version "1.0.0"
  sha256 "ad3f03ebae3e66c95e64730e936996847f70eb81d02b86b8a5949909ca20e00f"

  url "https://github.com/cballenar/dockerized-drupal-module-test-runner/archive/refs/tags/v#{version}.tar.gz"
  name "Dockerized Drupal Module Test Runner"
  desc "Standalone Dockerized QA runner for Drupal modules (PHPUnit, PHPCS, PHPStan)"
  homepage "https://github.com/cballenar/dockerized-drupal-module-test-runner"

  binary "dockerized-drupal-module-test-runner-#{version}/bin/drutest", target: "drutest"

  caveats <<~EOS
    Requires Docker with the Compose plugin (`docker compose`) or `docker-compose`.
    Run `drutest --help` inside any Drupal module directory containing a composer.json.
  EOS
end
