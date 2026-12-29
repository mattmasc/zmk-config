import argparse
import subprocess
from pathlib import Path


def git(repo, *args):
    return subprocess.check_output(["git", "-C", str(repo), *args], text=True).strip()


def revision(repo):
    commit = git(repo, "rev-parse", "HEAD")[:12]
    dirty = git(repo, "status", "--porcelain", "--ignore-submodules=dirty")
    return commit + ("*" if dirty else "")


def keycode(char):
    if char.isdigit():
        return "N" + char
    return {" ": "SPACE", "*": "STAR"}.get(char, char.upper())


def main():
    parser = argparse.ArgumentParser(description="Generate the Duet build ID overlay.")
    parser.add_argument("config_repo", type=Path)
    parser.add_argument("firmware_repo", type=Path)
    parser.add_argument("overlay", type=Path)
    args = parser.parse_args()

    build_id = f"c{revision(args.config_repo)} z{revision(args.firmware_repo)}"
    bindings = " ".join(f"&kp {keycode(char)}" for char in build_id)
    args.overlay.write_text(
        f"&build_id {{\n    bindings = <&macro_tap {bindings}>;\n}};\n",
        encoding="utf-8",
    )
    print(f"Duet build ID {build_id}")


if __name__ == "__main__":
    main()
