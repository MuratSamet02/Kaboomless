## What does this change?

<!-- One or two sentences. Link the issue: Fixes #123 -->

## How was it verified?

- [ ] `python3 tools/gen_i18n.py` and `SelfTest` pass (0 failures)
- [ ] Built the affected module(s) with Gradle
- [ ] Tried it on a real server (`/tntopt bench` table pasted below if explosion logic changed)

## Checklist

- [ ] Explosions are still never cancelled; `RAY_CACHE` still matches vanilla
- [ ] Player-visible text exists in en / tr / de / es / ru
- [ ] `gradle.properties` version bumped and `CHANGELOG.md` updated (verified vs. not verified)
- [ ] Docs updated if behaviour or config changed
- [ ] Unverified parts are labelled experimental

## Notes for reviewers

<!-- Risky areas, follow-ups, screenshots -->
