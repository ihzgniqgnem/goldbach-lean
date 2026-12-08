import re
import sys

# The only non-standard axioms a proof may depend on are declared external theorems.
ALLOWED = {
    "propext",
    "Classical.choice",
    "Quot.sound",
    "External.Buethe.buthe_psi_bound",
    "External.BMOR.bmor_psi_bound_3_105",
}


def main() -> int:
    text = open(sys.argv[1], encoding="utf-8").read()
    print(text)
    if "sorryAx" in text:
        print("FAIL: a proof depends on sorryAx")
        return 1
    matches = list(re.finditer(r"depends on axioms: \[([^\]]*)\]", text))
    axiom_free = text.count("does not depend on any axioms")
    if not matches and not axiom_free:
        print("FAIL: could not find an axiom audit line")
        return 1
    for match in matches:
        used = {name.strip() for name in match.group(1).split(",") if name.strip()}
        unexpected = used - ALLOWED
        if unexpected:
            print(f"FAIL: unexpected axioms {sorted(unexpected)}")
            return 1
    print(f"OK: audited {len(matches) + axiom_free} theorem axiom dependencies")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
