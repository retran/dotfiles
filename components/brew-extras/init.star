# components/brew-extras/init.star
#
# platform: macos
# after:     ["@stdlib//components/brew"]
#
# Homebrew formulae installed by hand that no stdlib or dotmeow component
# declares. luarocks here is Homebrew's (LuaJIT-era) build; stdlib's luarocks
# component installs a separate one over mise's Lua 5.4.

platforms = ["macos"]
after = ["@stdlib//components/brew"]

# go-task is not here: mise-extras installs task, the build meowpaw pins, and a
# second copy from Homebrew answered outside those projects, a version behind.
FORMULAE = [
    "entr",  # dotmeow fish-config's 05-ulimit.fish is written around it
    "findutils",
    "groff",
    "luajit",
    "luarocks",
    "poppler",
    "potrace",
]

# meowvim's silicon screenshots name "JetBrainsMono Nerd Font"; stdlib fonts
# installs Maple Mono only.
CASKS = [
    "font-jetbrains-mono-nerd-font",
]

def install(ctx):
    for name in FORMULAE:
        pkg(manager = "brew", name = name)
    for name in CASKS:
        pkg(manager = "brew", name = name, cask = True)

def upgrade(ctx):
    for name in FORMULAE:
        uppkg(manager = "brew", name = name)
    for name in CASKS:
        uppkg(manager = "brew", name = name, cask = True)

def uninstall(ctx):
    for name in FORMULAE:
        unpkg(manager = "brew", name = name)
    for name in CASKS:
        unpkg(manager = "brew", name = name, cask = True)
