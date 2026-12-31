# Contributing to Kaboomless

Thanks for helping! This project is small on purpose and careful about one thing: **explosions must never be cancelled, and `RAY_CACHE` must stay identical to vanilla.**

## Ground rules

1. **Never cancel an explosion.** Make it cheaper, merge it, or defer it — never delete it.
2. **Safe fallbacks.** If something cannot be applied (mixin target missing, API changed), fall back to vanilla and keep the server running. Optional features live in optional config (`required: false` mixin configs, reflection with defaults).
3. **Be honest about status.** Unverified work is labelled *experimental* in code, config, docs and release notes. Do not publish performance numbers you did not measure.
4. **Five languages.** Any player-visible text goes through `tools/gen_i18n.py` and ships in `en`, `tr`, `de`, `es`, `ru`. See [docs/TRANSLATING.md](docs/TRANSLATING.md).
5. **Keep names stable.** Command `/tntopt`, permissions `tntoptimizer.*`, mod id `tntoptimizer` and package `dev.tntoptimizer` are intentionally unchanged.

## Setup

- **JDK 25** and Gradle (CI uses `gradle-version: current`).
- No IDE-specific files are committed.

```bash
git clone https://github.com/MuratSamet02/Kaboomless && cd REPO
gradle :paper:build :fabric:build
```

## Before you open a pull request

```bash
python3 tools/gen_i18n.py                                  # regenerates I18n.java + Fabric lang JSON
java tools/Compile.java /tmp/o common/src                  # compile the pure-Java core + tests
java -cp /tmp/o dev.tntoptimizer.core.SelfTest             # must print 0 failures
java tools/Check.java paper paper/src/main common/src/main # static check (only "@Override" noise is expected)
```

If you touch explosion logic, also run `/tntopt bench` on a test server and paste the table in the PR. CI additionally boots real Paper and Fabric servers (`checks.yml`).

## Pull request checklist

- [ ] Version bumped in `gradle.properties` and an entry added to `CHANGELOG.md` (what changed, what is **verified**, what is **not**)
- [ ] `SelfTest` passes; new behaviour has a test where the core is involved
- [ ] Player-visible text exists in all five languages
- [ ] Docs updated (`README.md`, `docs/`) if behaviour or config changed
- [ ] Experimental/unverified parts are labelled as such

## Commit style

Short imperative subject (`Fix Folia build: exclude ApiImpl`), details in the body. One logical change per commit.

## Reporting bugs and ideas

Use the [issue templates](../../issues/new/choose). Please include your Minecraft, Paper/Fabric and Kaboomless versions, the relevant log and your settings.

By contributing you agree that your work is released under the [MIT license](LICENSE).
