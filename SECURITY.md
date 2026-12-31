# Security policy

## Supported versions

Only the **latest release** receives fixes.

## Reporting a vulnerability

Please **do not** open a public issue for security problems.

Use GitHub's private reporting: **Security → Report a vulnerability** on this repository (maintainers: enable it under *Settings → Code security → Private vulnerability reporting*).

Include what you found, how to reproduce it, the affected version and the impact (for example a crash or a way to bypass permissions such as `tntoptimizer.bypass`). We aim to acknowledge reports within a week.

## Scope

In scope: permission bypasses, crashes or freezes triggerable by players, unsafe handling of config files, the release/publish workflows. Out of scope: issues in Paper, Fabric, Minecraft or other plugins themselves.

## Supply chain notes

- Releases are built by GitHub Actions from this repository only.
- The update checker (off by default) only reads the public GitHub releases API and never downloads or installs anything.
- The optional bStats build sends nothing unless `metrics-plugin-id` is set.
