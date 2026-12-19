"""Locate the Rattle source tree from the compiler on PATH."""

def _rattle_repository(ctx):
    compiler = ctx.which("rattle")
    if not compiler:
        fail("Cannot find rattle on PATH")
    root = compiler.realpath.dirname.dirname
    if not root.get_child("bazel", "rules.bzl").exists:
        fail("Expected rattle on PATH to point to <Rattle source>/build/rattle")
    ctx.symlink(root, "")

rattle_repository = repository_rule(
    implementation = _rattle_repository,
    environ = ["PATH"],
    local = True,
)
