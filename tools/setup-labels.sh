#!/usr/bin/env bash
# Creates the project's issue labels (needs the GitHub CLI: gh auth login). Safe to re-run.
set -euo pipefail
mk() { gh label create "$1" --color "$2" --description "$3" --force; }
mk bug              d73a4a "Something is broken"
mk enhancement      a2eeef "New feature or improvement"
mk compatibility    0e8a16 "Works / does not work on a platform or with another plugin"
mk experimental     fbca04 "Touches an unverified build or option"
mk dependencies     0366d6 "Dependency or workflow updates"
mk translation      c5def5 "Language and wording"
mk "good first issue" 7057ff "Good for newcomers"
mk "help wanted"    008672 "Extra attention is needed"
