# Homebrew Tap (`cballenar/tap`)

Official [Homebrew](https://brew.sh) tap for CLI tools by [@cballenar](https://github.com/cballenar).

## Installation

Install any package directly:

```bash
brew install cballenar/tap/<package>

# Examples:
brew install cballenar/tap/arborist
brew install cballenar/tap/drupal-test-runner
```

Or tap first, then install:

```bash
brew tap cballenar/tap
brew install <package>
```

## Available Packages

| Package | Command(s) | Description |
| :--- | :--- | :--- |
| [`arborist`](https://github.com/cballenar/arborist) | `arborist`, `gar` | High-performance Git worktree and isolated database manager for local web development (DDEV, Lando, Docker). |
| [`drupal-test-runner`](https://github.com/cballenar/dockerized-drupal-module-test-runner) | `drutest` | Standalone Dockerized QA runner for Drupal modules (PHPUnit, PHPCS, PHPStan, Composer validation). |
