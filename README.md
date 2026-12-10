# Playground

A public scratch workspace for experiments, prototypes, build pipelines, and automation.

## Using this repository as a workbench

- Keep experiments in clearly named folders or short-lived branches.
- Use GitHub Actions for repeatable Linux builds and tests.
- Put generated files in `out/`; successful runs publish those files as assets on a GitHub Release.
- Every run creates a separate release named `Workbench run #N` with tag `workbench-run-<run-id>`.
- Release assets do not expire on the short retention timer used by Actions artifacts. Each individual release asset must still comply with GitHub's file-size limits.
- Keep credentials, signing keys, keystores, personal data, and private configuration out of this public repository. Use GitHub Actions secrets for credentials when a workflow genuinely needs them.

## Run the workbench

1. Open the **Actions** tab.
2. Select **Workbench**.
3. Choose **Run workflow**.
4. Open the **Releases** page to download that run's output files.

The workflow uses GitHub-hosted `ubuntu-latest` and Java 21. Runner availability and usage policies are controlled by GitHub and the account/repository configuration.

## Layout

- `.github/workflows/workbench.yml` — manually triggered workbench runner and release publisher.
- `scripts/workbench.sh` — environment inspection and workspace bootstrap.
- `out/` — generated output; intentionally ignored by Git and published to releases.
