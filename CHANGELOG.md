# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Changed

- Adopted hardened SHA-pinned GitHub Actions workflows, grouped Dependabot updates with release cooldowns, and unattended minor/patch Dependabot auto-merge.
- Standardized `Makefile` (`format-check`, `analyze`, non-mutating `all`/`install`), `.pre-commit-config.yaml`, and `README.md` header.
- Updated CI matrix to Node.js LTS versions (`20`, `22`, `24`) and added weekly scheduled site deploys for auto-merged updates.

## [2.0.1] - 2026-09-03

### Changed

- Maintenance release with updated dependencies and npm Trusted Publishing provenance.
