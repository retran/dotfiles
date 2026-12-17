# init.star — shared base (work machine)
#
# Thin layer over the dotmeow shared module. This file is the COMMON base and
# is the complete config for the WORK machine. Personal / home-only apps are
# NOT listed here — they live in local.star.personal and are opted into per
# machine via local.star (gitignored; meowctl appends its components to this
# base). See README.
#
#   Work machine:  init.star only.
#   Home machine:  ln -sf local.star.personal local.star   (adds personal apps)

# --- shared environment (dotmeow) ---

component("@dotmeow")

# --- AI tools ---

# Claude Code comes from dotmeow (its claude-cli component).
component("@stdlib//components/opencode")
component("codex")

# --- languages / build ---

# The development bundles bring each language's server and linter too, which
# meowvim configures: gopls and golangci-lint, ruff and pyright.
component("@stdlib//bundles/go-development")
component("go-extras")
component("@stdlib//components/node")
component("@stdlib//bundles/python-development")
component("@stdlib//components/rust")
component("@stdlib//components/gradle")
component("@stdlib//components/maven")

# --- git / brew extras ---

component("@stdlib//components/git")
component("@stdlib//components/tig")
component("brew-extras")
component("mise-extras")

# --- Mac App Store (base) ---

component("@stdlib//components/kindle")
component("@stdlib//components/runcat")
component("@stdlib//components/24hr_wallpaper")
component("xcode")
# Keynote, Numbers and Pages come from dotmeow's modern-macos bundle.
