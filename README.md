# Playground

A public scratch workspace for experiments, prototypes, build pipelines, and automation.

## Projects

- `Memoir` — an offline-first Android journal. Its source is stored in `memoir-source/` as a checksum-verified compressed archive split into text chunks for reliable repository writes.

## Using this repository as a workbench

- Keep experiments in clearly named folders or short-lived branches.
- Use GitHub Actions for repeatable Linux builds and tests.
- Put generated files in `out/`; successful workbench runs publish those files as assets on a GitHub Release.
- Project-specific Android builds publish their APKs and source archives as separate GitHub Releases.
- Release assets do not expire on the short retention timer used by Actions artifacts. Each individual release asset must still comply with GitHub's file-size limits.
- Keep credentials, signing keys, keystores, personal data, and private configuration out of this public repository. Memoir's development signing key is stored in the Actions cache, not in Git.

## Run the workbench

1. Open the **Actions** tab.
2. Select **Workbench**.
3. Choose **Run workflow**.
4. Open the **Releases** page to download that run's output files.

The workbench uses GitHub-hosted `ubuntu-latest` and Java 21. Android project builds use their own workflow and toolchain. Runner availability and usage policies are controlled by GitHub and the account/repository configuration.

## Layout

- `.github/workflows/workbench.yml` — manually triggered workbench runner and release publisher.
- `.github/workflows/memoir-build.yml` — Gradle-free Memoir APK build, validation, and release.
- `scripts/workbench.sh` — environment inspection and workspace bootstrap.
- `memoir-source/` — integrity-checked Memoir source archive, split into text chunks.
- `out/` — generated workbench output; intentionally ignored by Git and published to releases.
