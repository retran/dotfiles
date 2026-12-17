# components/go-extras/init.star
#
# platform: all
# after:     ["@stdlib//bundles/go-development"]
#
# Go tools meowvim uses that stdlib has no component for: goimports, which
# conform formats Go with, and Delve, without which meowvim leaves dap-go off.

after = ["@stdlib//bundles/go-development"]

TOOLS = [
    "go:golang.org/x/tools/cmd/goimports",
    "go:github.com/go-delve/delve/cmd/dlv",
]

def _activate_shims(ctx):
    home = ctx.env("HOME")
    if home:
        ctx.add_path(home + "/.local/share/mise/shims")

def install(ctx):
    _activate_shims(ctx)
    for name in TOOLS:
        pkg(manager = "mise", name = name, version = "latest")

def verify(ctx):
    _activate_shims(ctx)
    for binary in ["goimports", "dlv"]:
        if not ctx.which(binary):
            fail("go-extras: MISSING " + binary)

def upgrade(ctx):
    _activate_shims(ctx)
    for name in TOOLS:
        uppkg(manager = "mise", name = name)

def uninstall(ctx):
    _activate_shims(ctx)
    for name in TOOLS:
        unpkg(manager = "mise", name = name)
