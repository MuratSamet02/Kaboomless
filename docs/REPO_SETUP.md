# One-time repository setup

Everything here is a few clicks. Do it once after pushing the repository.

## 1. Placeholders are filled in for you

README and docs contain a placeholder (the word OWNER, a slash, the word REPO) in links and badges. The workflow **Repo setup** (`repo-setup.yml`) replaces it with your real `owner/repository` on the first push to `main` and commits the result with `[skip ci]`. You can also run it manually from the *Actions* tab.

## 2. About box (right side of the repo page)

- **Description:** `Fast TNT explosion engine for Paper and Fabric — same craters, no cancelled blasts, no lag.`
- **Website:** `https://MuratSamet02.github.io/Kaboomless/` (after step 4)
- **Topics:** `minecraft` `paper` `papermc` `fabric` `fabricmc` `minecraft-plugin` `minecraft-mod` `tnt` `explosion` `performance` `optimization` `lag` `folia` `neoforge` `forge`

## 3. Social preview image

*Settings → General → Social preview → Upload* `docs/assets/social.png` (1280×640). This is the picture shown when the link is shared.

## 4. GitHub Pages (project website)

*Settings → Pages → Build and deployment → Source: **GitHub Actions***. Then run the **Pages** workflow (or push a change under `docs/site/`).

## 5. Discussions and security reporting

- *Settings → General → Features → ✅ Discussions* (the issue form links to it).
- *Settings → Code security → ✅ Private vulnerability reporting*.

## 6. Labels

Run once with the GitHub CLI: `bash tools/setup-labels.sh` (creates `bug`, `enhancement`, `compatibility`, `experimental`, `dependencies`, `translation`, `good first issue`, `help wanted`).

## 7. Branch protection (optional but recommended)

*Settings → Branches → Add rule* for `main`: require the **Core self-test** check to pass before merging.

## 8. Publishing to Modrinth / Hangar

See [PUBLISHING.md](PUBLISHING.md) for the secrets and variables.
