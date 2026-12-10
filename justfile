# SPDX-FileCopyrightText: 2026 Digg - Agency for Digital Government
#
# SPDX-License-Identifier: CC0-1.0

# Quality checks and automation for Wallet Utvecklarportal
# Run 'just' to see available commands

# Color variables
CYAN_BOLD := "\\033[1;36m"
GREEN := "\\033[1;32m"
BLUE := "\\033[1;34m"
NC := "\\033[0m"

# ==================================================================================== #
# DEFAULT - Show available recipes
# ==================================================================================== #

# Display available recipes
default:
    @printf "{{ CYAN_BOLD }} Wallet Utvecklarportal{{ NC }}\n\n"
    @printf "Quick start: {{ GREEN }}just install{{ NC }} | {{ BLUE }}just verify{{ NC }}\n\n"
    @just --list --unsorted

# ==================================================================================== #
# SETUP - Development environment setup
# ==================================================================================== #

# ▪ Install devtools and tools
[group('setup')]
install: tools-install npm-install bundle-install

# ▪ Install the pinned development tools
[group('setup')]
setup-devtools:
    @mise install

# Check required tools are installed
[group('setup')]
check-tools:
    @mise exec -- nanolinter check-tools --required-for-plan

# Install tools via mise
[group('setup')]
tools-install:
    @mise install

# Install npm dependencies (for mermaid-cli)
[group('setup')]
npm-install:
    mise exec -- npm ci --include=dev

# Install Ruby dependencies (for Jekyll)
[group('setup')]
bundle-install:
    mise exec -- bundle install

# ==================================================================================== #
# BUILD & SERVE - Site operations
# ==================================================================================== #

# Build the Jekyll site
[group('build')]
build:
    mise exec -- bundle exec jekyll build

# Start local Jekyll development server
[group('build')]
serve:
    mise exec -- bundle exec jekyll serve

# Generate Mermaid diagrams
[group('build')]
diagrams:
    mise exec -- bundle exec rake diagrams

# Build site and verify all internal and external links
[group('verify')]
check-links: build
    mise exec -- lychee --config lychee.toml --root-dir {{ justfile_directory() }}/_site _site

# Build site and audit accessibility with Lighthouse CI
[group('verify')]
check-a11y: build
    npx lhci autorun

alias a11y := check-a11y

# ==================================================================================== #
# VERIFY - Quality assurance
# ==================================================================================== #

# ▪ Run all checks (linters + link checks + accessibility)
[group('verify')]
verify: check-tools lint-all

# ==================================================================================== #
# LINT - Code quality checks
# ==================================================================================== #

# ▪ Run all linters with summary
[group('lint')]
lint-all: lint-fast check-links check-a11y

# Run fast linters only (excludes checks for links and accessibility)
[group('lint')]
lint-fast:
    @mise exec -- nanolinter verify
    @just lint-sembr
    @just lint-spelling

# Validate version control
[group('lint')]
lint-version-control:
    @mise exec -- nanolinter lint version-control

# Validate commit messages
[group('lint')]
lint-commits:
    @mise exec -- nanolinter lint commits

# Scan for secrets
[group('lint')]
lint-secrets:
    @mise exec -- nanolinter lint secrets

# Lint YAML files
[group('lint')]
lint-yaml:
    @mise exec -- nanolinter lint yaml

# Lint markdown files
[group('lint')]
lint-markdown:
    @mise exec -- nanolinter lint markdown

# Lint shell scripts
[group('lint')]
lint-shell:
    @mise exec -- nanolinter lint shell

# Check shell formatting
[group('lint')]
lint-shell-fmt:
    @mise exec -- nanolinter lint shell-format

# Lint GitHub Actions
[group('lint')]
lint-actions:
    @mise exec -- nanolinter lint actions

# Check license compliance
[group('lint')]
lint-license:
    @mise exec -- nanolinter lint license

# Lint container files (Containerfile)
[group('lint')]
lint-container:

# Lint XML files
[group('lint')]
lint-xml:
    @mise exec -- nanolinter lint xml

# Check spelling
[group('lint')]
lint-spelling:
    #!/usr/bin/env bash
    set -euo pipefail
    printf '%s\n' "SPELLING"
    echo
    if [[ ! -d node_modules ]]; then
      printf '%s\n' "Error: node_modules not found. Run 'just npm-install' first." >&2
      exit 1
    fi
    if find . -type f -iname '*.md' -print0 |
               grep -zve 'node_modules' |
               xargs -0 mise exec -- npx --no-install cspell; then
      printf '%s\n' "No spelling errors detected"

      exit 0
    else
      echo
      printf '%s\n' "At least one spelling error was detected!

      Please check each reported error and either:

        1. correct the spelling, or
        2. add a new entry to the list of allowed words."

      exit 1
    fi

# Lint semantic line breaks
[group('lint')]
lint-sembr:
    #!/usr/bin/env bash
    set -euo pipefail
    printf '%s\n' "SEMANTIC LINE BREAKS (SNAPPER)"
    if find . -type f -iname '*.md' -print0 |
        grep -zve 'node_modules' |
        xargs -0 snapper-fmt --check 2> /dev/null; then

      printf '%s\n' "No missing line breaks detected"

      exit 0
    else
      printf '%s\n' "At least one formatting issue was detected!

      Please run \`just lint-sembr-fix\` to automatically fix the problems."

      exit 1
    fi

# ==================================================================================== #
# LINT-FIX - Auto-fix code issues
# ==================================================================================== #

# ▪ Fix all auto-fixable issues
[group('lint-fix')]
lint-fix: lint-yaml-fix lint-markdown-fix lint-shell-fmt-fix lint-sembr-fix
    #!/usr/bin/env bash
    set -euo pipefail
    printf '%s\n' "All auto-fixes completed"

# Fix YAML formatting
[group('lint-fix')]
lint-yaml-fix:
    @mise exec -- nanolinter lint yaml --fix

# Fix markdown formatting
[group('lint-fix')]
lint-markdown-fix:
    @mise exec -- nanolinter lint markdown --fix

# Fix shell formatting
[group('lint-fix')]
lint-shell-fmt-fix:
    @mise exec -- nanolinter lint shell-format --fix

# Fix semantic line breaks
[group('lint-fix')]
lint-sembr-fix:
    #!/usr/bin/env bash
    set -euo pipefail
    printf '%s\n' "SEMANTIC LINE BREAKS (SNAPPER)"
    if find . -type f -iname '*.md' -print0 |
        grep -zve 'node_modules' |
        xargs -0 snapper-fmt --in-place; then
      printf '%s\n' "Text formatted"
    else
      printf '%s\n' "Something went wrong"
    fi

# ==================================================================================== #
# INTERNAL
# ==================================================================================== #
