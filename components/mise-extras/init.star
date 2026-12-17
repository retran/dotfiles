# components/mise-extras/init.star
#
# platform: all
# after:     ["@stdlib//components/mise"]
#
# Global mise tools installed by hand that no stdlib or dotmeow component
# declares: actionlint for GitHub workflow files, ninja for builds, and task,
# the go-task build meowpaw pins, so the same one answers outside its projects.

after = ["@stdlib//components/mise"]

TOOLS = ["actionlint", "ninja", "task"]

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
    for name in TOOLS:
        if not ctx.which(name):
            fail("mise-extras: MISSING " + name)

def upgrade(ctx):
    _activate_shims(ctx)
    for name in TOOLS:
        uppkg(manager = "mise", name = name)

def uninstall(ctx):
    _activate_shims(ctx)
    for name in TOOLS:
        unpkg(manager = "mise", name = name)
