import re
import sys

# The only non-standard axiom the proof may depend on is the declared external theorem.
ALLOWED = {
    "propext",
    "Classical.choice",
    "Quot.sound",
    "External.Buethe.buthe_psi_bound",
}


def main() -> int:
    text = open(sys.argv[1], encoding="utf-8").read()
    print(text)
    if "sorryAx" in text:
        print("FAIL: the proof depends on sorryAx")
        return 1
    match = re.search(r"depends on axioms: \[([^\]]*)\]", text)
    if match is None:
        if "does not depend on any axioms" in text:
            print("OK: no axioms")
            return 0
        print("FAIL: could not find the axiom audit line")
        return 1
    used = {name.strip() for name in match.group(1).split(",") if name.strip()}
    unexpected = used - ALLOWED
    if unexpected:
        print(f"FAIL: unexpected axioms {sorted(unexpected)}")
        return 1
    print(f"OK: axiom dependencies {sorted(used)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
