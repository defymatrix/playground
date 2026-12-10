# Playground

A public scratch workspace for experiments, prototypes, build pipelines, and automation.

## Using this repository as a workbench

- Keep experiments in clearly named folders or short-lived branches.
- Use GitHub Actions for repeatable Linux builds and tests.
- Put generated files in `out/`; the Workbench workflow uploads that directory as an artifact.
- Keep credentials, signing keys, keystores, personal data, and private configuration out of this public repository. Use GitHub Actions secrets for credentials when a workflow genuinely needs them.

## Run the workbench

1. Open the **Actions** tab.
2. Select **Workbench**.
3. Choose **Run workflow**.
4. Open the run and download the `workbench-output` artifact.

The workflow currently uses GitHub-hosted `ubuntu-latest` and Java 21. Runner type, availability, and usage limits are controlled by GitHub and the account/repository configuration.

## Layout

- `.github/workflows/workbench.yml` — manually triggered workbench runner.
- `scripts/workbench.sh` — environment inspection and workspace bootstrap.
- `out/` — generated output; intentionally ignored by Git.
