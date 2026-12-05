"""Preflight the audit policy. Rocq type-checking and assumption audits follow."""
import json
import sys
from pathlib import Path


def main():
    root, decoder = sys.argv[1:]
    mode, required = {
        "vnull": ("final", {"VNULL_PLAIN_HALTS", "VNULL_NO_LEAK_EXACT"}),
        "zero12v": ("top", {"ZERO12V_FULL"}),
    }[decoder]
    policy = json.loads((Path(root) / "audits/policy.json").read_text())
    missing = required.difference(policy.get(mode, {}).get("terms", []))
    if missing:
        names = ", ".join(sorted(missing))
        sys.exit(f"FAIL: {decoder} full verification requires the audited, "
                 f"premise-free endpoint(s) {names}. Conditional results cannot pass.")


if __name__ == "__main__":
    main()
