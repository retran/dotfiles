# components/xcode/init.star
#
# platform: macos
# after:     ["@stdlib//components/mas"]
#
# Xcode — Mac App Store. stdlib has no component for it yet.

platforms = ["macos"]
after = ["@stdlib//components/mas"]

def install(ctx):
    pkg(manager = "mas", name = "497799835")  # Xcode

def verify(ctx):
    # `mas list` alone succeeds without Xcode; look for its id.
    r = ctx.run("sh", ["-c", "mas list | grep -q '^ *497799835 '"])
    if r.exit_code != 0:
        fail("xcode: Xcode (497799835) is not installed")

def upgrade(ctx):
    uppkg(manager = "mas", name = "497799835")

def uninstall(ctx):
    unpkg(manager = "mas", name = "497799835")
