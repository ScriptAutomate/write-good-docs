# write-good-docs contributing guide

Thank you for helping improve write-good-docs. This guide is for
maintainers and contributors. If you only want to use the skill, the
[README](README.md) has everything you need.

We accept these contributions:

- Changes to how the skill works: see [Change the skill](#change-the-skill).
- Updates to a newer release of The Good Docs Project templates: see
  [Refresh the templates](#refresh-the-templates).
- Bug reports for the skill or its scripts: see
  [Report issues](#report-issues).

We don't accept hand edits to the files under `references/`, or to the
generated content-type tables in `SKILL.md`. Both come from an upstream
release, and the next refresh overwrites hand edits. To change a
template or guide, contribute it to
[The Good Docs Project](https://gitlab.com/tgdp/templates) instead.

## Project overview

write-good-docs is an Agent Skill. It gives an AI agent The Good Docs
Project (TGDP) templates and guides, plus a workflow for writing and
reviewing docs with them. See the [README](README.md) for the full
description.

## What lives where

| Path | Owner | Edit it by |
|---|---|---|
| `SKILL.md` (outside the generated block) | This project | Hand |
| `SKILL.md` between the `BEGIN generated` / `END generated` markers | TGDP's `index.json` | `maintainer/sync-references.py` |
| `references/` | TGDP | `maintainer/sync-references.py` |
| `scripts/` | This project. These scripts are for skill users. | Hand |
| `maintainer/` | This project. These scripts are for maintainers only. | Hand |
| `evals/` | This project. A benchmark for maintainers; the skill never loads it. | Hand |
| `README.md`, `CONTRIBUTING.md` | This project | Hand |

Everything in `SKILL.md` is loaded into the agent's context each time the
skill runs. Keep maintainer-only material out of it and put it here
instead.

## Before you start

Make sure you have:

- Python 3. The maintainer scripts use only the standard library.
- `bash`, `awk` and `grep` for `scripts/check-leftovers.sh`.
- [skill-validator](https://github.com/agent-ecosystem/skill-validator)
  to validate the skill.
- Network access to `gitlab.com` to refresh the templates.

[just](https://just.systems/) is optional. `.justfile` wraps each task
below; run `just` to list them.

Instead of installing these yourself, you can use the dev container in
`.devcontainer/`. It has Python 3.15, skill-validator (the version in
`.devcontainer/skill-validator-version`), just and git. Open the
repository in an editor that supports dev containers, or use just with
podman or docker:

```bash
export USE_CONTAINER_DEV=podman   # or docker
just build-devcontainer           # once, and after changing .devcontainer/
just check                        # every task now runs in the container
```

You don't need git or a clone of the TGDP repository to refresh the
templates.

## Change the skill

1. Edit `SKILL.md` or the files in `scripts/`.
2. If you changed a doc in this repo, check it with the skill's own
   leftovers check, for example:

   ```bash
   scripts/check-leftovers.sh references/readme/template_readme.md README.md
   # or: just leftovers references/readme/template_readme.md README.md
   ```

   The first argument is the template the doc follows and the second
   is the doc. The check exits with `1` and lists any template
   placeholders or boilerplate still in the doc.

3. Validate the skill. See [Validate the skill](#validate-the-skill).
4. Start a new agent session and try the skill on a real request, such
   as `/write-good-docs how-to <task>` in Claude Code.
5. If you changed `SKILL.md`, re-run the benchmark. See
   [Measure the skill](#measure-the-skill).

## Validate the skill

[skill-validator](https://github.com/agent-ecosystem/skill-validator)
checks the skill against the Agent Skills spec and reports its token
cost. Run it with:

```bash
maintainer/validate.py   # or: just validate
```

The script runs this command and prints its report:

```bash
skill-validator check --allow-extra-frontmatter --skip-orphans \
  --allow-nested-paths=references \
  --allow-dirs=evals,maintainer --exclude-token-paths=evals,maintainer \
  write-good-docs
```

The validator fails if the folder name doesn't match the skill's `name`,
so the script runs it through a temporary `write-good-docs` symlink, and
your clone's folder can have any name.

The flags accept choices this repository makes on purpose:

| Flag | Why |
|---|---|
| `--allow-extra-frontmatter` | `argument-hint` is a Claude Code field that the spec doesn't define. |
| `--skip-orphans` | `SKILL.md` links each `references/<type>/` folder and explains its file names, rather than linking every file. |
| `--allow-nested-paths=references` | TGDP files are grouped in one folder per content type. |
| `--allow-dirs`, `--exclude-token-paths` | `evals/` and `maintainer/` are for maintainers. Agents never load them. |

Expect three warnings, for `README.md`, `CONTRIBUTING.md` and `LICENSE`,
because the repository root is also the skill folder. With only those
warnings, `skill-validator` exits with `2` and `maintainer/validate.py`
exits with `0`. The script exits with `1` and lists anything else, such
as a new file at the root, which agents could load with the skill. Keep
maintainer-only files in `maintainer/` or in a dotfile or dot folder,
as `.justfile` and `.devcontainer/` are.

### Update skill-validator

The dev container installs the skill-validator version named in
`.devcontainer/skill-validator-version`. To move to a newer release:

1. Find the release tag on the
   [skill-validator releases page](https://github.com/agent-ecosystem/skill-validator/releases),
   for example `v1.9.0`.
2. Put the tag in `.devcontainer/skill-validator-version`, including
   the leading `v`.
3. Rebuild the dev container and validate:

   ```bash
   just build-devcontainer
   just validate
   ```

   The build downloads the release for your CPU architecture and stops
   if it doesn't match the release's checksums file.

4. If `just validate` lists unexpected findings, decide for each one:
   - If it's a real problem in the skill, fix the skill.
   - If it flags a choice this repository makes on purpose, add the
     flag that allows it to `FLAGS` in `maintainer/validate.py`, and a
     row explaining why to the flags table above. For a new warning
     about a root file, add the file to `EXPECTED_WARNING_FILES`
     instead, and list it in the expected warnings above.
5. Commit `.devcontainer/skill-validator-version` together with any
   changes from step 4.

If you run skill-validator on your own machine instead of in the dev
container, install the same version, so your results match everyone
else's.

## Measure the skill

The `evals/` folder holds a benchmark. It checks whether the skill makes
an agent write better docs than the same agent without the skill. It
contains:

- `evals/evals.json`: six realistic requests, each with the checks a
  good answer must pass. Each one tests something the skill measurably
  improves: build a README from project facts, write a how-to as a real
  numbered procedure, curate release notes from a commit log, review
  a weak README by ranking its gaps, write a tutorial that builds one
  result, and recommend separate docs when asked for one doc that
  serves two reader goals.
- `evals/files/tidyfeed/`: a small, made-up command-line tool. The
  requests are about this tool, so a doc that invents a flag, an
  environment variable or a URL can be caught.
- `evals/check_outputs.py`: runs the checks marked `[script]` in
  `evals.json` against one run's output. A grader agent judges the
  rest.

To run the benchmark, use Anthropic's
[skill-creator](https://github.com/anthropics/skills/tree/main/skills/skill-creator)
in Claude Code:

1. Install skill-creator, as described in
   [Run evals with skill-creator](https://code.claude.com/docs/en/skills#run-evals-with-skill-creator).
2. Ask Claude to use skill-creator to evaluate this skill with the evals
   in `evals/evals.json`. It runs each request with and without the
   skill, grades the results and produces a report with pass rates,
   time and tokens for each.
3. Keep the results outside this repository. skill-creator's
   `<skill-name>-workspace/` folder is for local use only.

A change to `SKILL.md` shouldn't lower the with-skill pass rate. Mention
the before and after pass rates in your pull request.

### Check when the skill triggers

`evals/trigger-evals.json` lists requests that should and shouldn't make
an agent use the skill. If you change the `description` in `SKILL.md`,
run them with skill-creator's `scripts/run_eval.py` on each model you
care about, and compare with the latest trigger results in
[`evals/RESULTS.md`](evals/RESULTS.md).

Run it from an empty folder outside any project that already has this
skill installed, or the installed copy competes with the one under test.
`run_eval.py` has three problems that skew results: parallel runs share
one commands folder, only the first tool call is checked, and failed runs
count as not triggering. Apply the fixes described in `RESULTS.md`
before you trust the numbers. `--num-workers 1` avoids only the first
problem.

## Refresh the templates

When TGDP publishes a new release tag:

1. Run the sync script with the tag:

   ```bash
   maintainer/sync-references.py <tag>   # or: just sync <tag>
   ```

   For example, `maintainer/sync-references.py v1.6.0`. The script:

   - downloads the tag's release archive from GitLab
   - replaces every content-type directory under `references/`, and
     `references/writing-tips.md`
   - rewrites `references/UPSTREAM.md` with the tag, commit and commit
     date
   - regenerates the content-type tables in `SKILL.md` from upstream's
     `index.json`
   - checks the hand-written type names first: every type in the
     "Commonly confused pairs" list in `SKILL.md`, and every example in
     the pack table in `README.md`, must still exist in that release and
     pack. If any is stale, the script lists them all and stops before
     changing any files.

2. Review the changes:

   ```bash
   git diff --stat
   git diff SKILL.md references/UPSTREAM.md
   ```

3. If the script printed `new types in no 'Commonly confused pairs'
   entry:`, decide for each listed type whether readers could mistake it
   for another one. If they could, add a pair to that list in `SKILL.md`.
   Not every type needs one. Writing the pairs is left to you on
   purpose: which types get confused, and why, is a judgment call.

   If upstream introduced a new pack, the script stops with
   `unknown pack`. In that case, add the pack to `PACKS` in
   `maintainer/sync-references.py`, add a row for it to the pack table in
   `README.md` and to `README_PACKS`, then run the script again.

Running the script twice with the same tag produces no changes.

### Sync options

| Option | Use it to |
|---|---|
| `--zip <file>` | Use a release archive you already downloaded instead of downloading it again. |
| `--commit-date YYYY-MM-DD` | Skip the GitLab API call that looks up the commit date. Combine this with `--zip` to run offline. |

### Troubleshoot the sync

| Error | Cause and fix |
|---|---|
| `SKILL.md lacks the ... markers` | The `BEGIN generated` or `END generated` comment in `SKILL.md` was removed. Restore both, then run the script again. |
| `index.json lists '<type>' but the archive has no such dir`, or `dirs missing from index.json` | Upstream's index and folders disagree. The script stops before changing any files. Report the problem to TGDP. |
| `hand-written type references are stale` | A type in the "Commonly confused pairs" list was removed or renamed upstream, or a `README.md` pack-table example moved to another pack. Fix each listed line, then run the script again. No files were changed. |
| `README.md's pack table lacks a '<label>' row` or `SKILL.md lacks the 'Commonly confused pairs' list` | A heading or row the check reads was renamed or removed. Restore it, or update `README_PACKS` or `PAIRS_HEADING` in the script to match. |
| `archive comment is not a commit SHA` | The file isn't a GitLab release archive. Use the archive URL for the tag, or remove `--zip`. |

## Report issues

[Open an issue](https://github.com/ScriptAutomate/write-good-docs/issues/new/choose)
and choose the **Bug report** form. It
asks for the request you gave the agent, what it produced, and what you
expected. The form is defined in `.github/ISSUE_TEMPLATE/bug_report.yml`.

## Commit messages

Use [Conventional Commits](https://www.conventionalcommits.org/), as the
existing history does. For example: `feat(sync): read SHA from archive`.
