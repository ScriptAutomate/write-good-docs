---
name: write-good-docs
description: Drafts and reviews software docs using The Good Docs Project templates and guides — picks the right content type (README, how-to, tutorial, concept, reference, release notes, API docs, community docs, and more), then fills it from real project facts. Use when asked to write, draft, restructure, or review a doc — e.g. "write a README for X", "draft a how-to / tutorial", "write release notes / a changelog", "add a CONTRIBUTING guide / code of conduct", "document this API", "is this README missing anything", or "which kind of doc should I write".
license: MIT-0
argument-hint: "[content-type] [what to document]"
---

# write-good-docs

Docs written from a blank page drift toward whatever the author
happened to think of: READMEs with no "who is this for", how-tos that
silently become tutorials, release notes that are just commit logs.
The Good Docs Project templates encode researched structure for the
common content types, and each one ships a guide explaining *why* every
section exists — which is what lets a draft be adapted intelligently
rather than filled in mechanically. This skill puts that material one
`Read` away and says how to use it.

Everything under `references/` is vendored verbatim from
[gitlab.com/tgdp/templates](https://gitlab.com/tgdp/templates) (MIT-0,
see `LICENSE`); `references/UPSTREAM.md` records the tag and commit.
Never hand-edit those files, or the tables below: maintainers
regenerate both from an upstream release (see `CONTRIBUTING.md`).

## Pick the content type

If unsure, start from the **core pack**: it's the fundamental set
every documentation project needs. Files column: **T**emplate,
**G**uide, **P**rocess, **R**esources, **E**xample.

<!-- BEGIN generated: content types (maintainer/sync-references.py) -->
### Core documentation pack

| Type | Use it for | Files |
|---|---|---|
| [concept](references/concept/) | An explanation of a concept, context, or background information about a product or its features. | T G P R E |
| [how-to](references/how-to/) | A how-to is a concise set of numbered steps to do one task with the product. | T G |
| [readme](references/readme/) | README files include information users need to know about your project, including how users can engage with the project and get started with the tool. | T G P R E |
| [reference](references/reference/) | A reference article provides users with descriptions of specific components or characteristics of an application. | T G P R |
| [release-notes](references/release-notes/) | Release notes communicate new features, improvements, bug fixes, and known issues about a product to users and stakeholders. | T G P R |
| [troubleshooting](references/troubleshooting/) | A list of common problems (referred to as symptoms) experienced by users, an explanation of the causes, and steps to resolve the issue. | T G P R |
| [tutorial](references/tutorial/) | Instructions for setting up an example project using the product, intended for the purpose of hands-on learning. | T G |

### Open source community pack

| Type | Use it for | Files |
|---|---|---|
| [bug-report](references/bug-report/) | The bug report is an issue template that your users can fill out to provide you with higher-quality, actionable bug issues for your product. | T G |
| [changelog](references/changelog/) | Changelogs document significant product changes in reverse-chronological order. This template offers a more technical, comprehensive alternative to standard release notes. | T G P R |
| [code-of-conduct](references/code-of-conduct/) | A Code of Conduct helps you govern your open source or developer community to ensure it remains healthy and open. | T G |
| [code-of-conduct-incident-record](references/code-of-conduct-incident-record/) | Used as part of the Code of Conduct process, an incident record is a form that is filled out when a community moderator takes an incident report from a community member. | T G |
| [code-of-conduct-remediation-record](references/code-of-conduct-remediation-record/) | Used as part of the Code of Conduct process, a remediation record is a form that is filled out when a community moderator meets with a community member to explain the consequences of a Code of Conduct violation. | T G |
| [code-of-conduct-response-plan](references/code-of-conduct-response-plan/) | Used as part of the Code of Conduct process, the response plan explains the policy your team will follow as you handle Code of Conduct incidents. | T G |
| [contributing-guide](references/contributing-guide/) | A CONTRIBUTING document tells users how they can contribute to your open source project and join the community. | T G E |
| [our-team](references/our-team/) | Our team documents help you clearly communicate who belongs to your open source project or organization and how contributors can contact or work with them. | T G |
| readme | Also part of this pack — see Core documentation pack above | |

### Miscellaneous pack (for maturing doc sets)

| Type | Use it for | Files |
|---|---|---|
| [api-getting-started](references/api-getting-started/) | API getting started guides help new users with the process of creating a minimum working example with your API. | T G P R |
| [api-reference](references/api-reference/) | API references are technical manuals that provide API specifications and integration instructions to help your audience understand the service. | T G E |
| [contact-support](references/contact-support/) | A contact support page typically includes a list of the communication channels, discussion forums, and links to other resources to assist users with issues that they are having with your product. | T G P R |
| [glossary](references/glossary/) | A reference document that lists and organizes terms and their definitions that are unique to your organization or which you use in a specific way. | T G P R E |
| [installation-guide](references/installation-guide/) | An installation guide explains all the necessary steps to install the product and set it up for further use. | T G P R |
| [meeting-notes](references/meeting-notes/) | Meeting notes are essential tools for keeping track of key points, action items, and decisions in a team meeting. They serve as a shared record and reference for understanding team member responsibilities and important information. | T G P R |
| [quickstart](references/quickstart/) | A quickstart introduces your users to your application for the first time. It focuses on the primary feature of the application and helps your users to start using the application as quickly as possible. | T G |
| [runbook](references/runbook/) | A runbook is a detailed how-to guide for completing a commonly repeated task or procedure within a company's IT operations process. Runbooks are frequently used by IT teams, customer support representatives, and engineers when troubleshooting common issues that need to be resolved by following a standardized process. | T G P R |
| [sdk-getting-started](references/sdk-getting-started/) | An SDK getting started guide helps developers install, configure, and run a software development kit (SDK) for the first time. They are often the first documentation developers read when evaluating an SDK. They are usually updated alongside SDK releases to ensure that installation instructions, setup steps, and code examples still work with the updated SDK. | T G P R |
| [sdk-overview](references/sdk-overview/) | An SDK overview is a high-level introduction that explains what the SDK does, who it's for, and how to use it. It provides readers with a clear understanding of the SDK's purpose, requirements, and key features. | T G P R |
| [style-guide](references/style-guide/) | A style guide provides project contributors with general guidelines for writing project documentation. | T G E |
| [terminology-system](references/terminology-system/) | Using this template, writing teams can ensure they consistently use and translate the same terms across all the documentation in their system. (`.csv`/`.htm` templates) | T G P R E |
| [user-goals-and-objectives](references/user-goals-and-objectives/) | A pre-writing template that guides writers to define their users' real-world goals and the knowledge and tasks users need to achieve those goals with the tool. | T G P R |
| [user-personas](references/user-personas/) | User personas are a framework to identify the characteristics that differentiate each user type for your product or service. Discovering more about your users will help you make user-centric product decisions and produce better documentation. | T G P R |
<!-- END generated: content types -->

Commonly confused pairs — decide deliberately:
- **how-to vs tutorial**: how-to assumes competence and gets one task
  done; tutorial teaches by building something, and learning is the goal.
- **quickstart vs tutorial vs installation-guide**: quickstart is the
  shortest path to first value; installation-guide is exhaustive setup;
  tutorial is guided learning.
- **release-notes vs changelog**: release notes are curated for users;
  a changelog is the comprehensive, technical record.
- **concept vs reference**: concept explains *why/what it means*;
  reference lists *what exists* for lookup.
- **how-to vs runbook**: how-to gets an end user through one task;
  runbook is an operations team's standard procedure for an incident or
  routine task, written for readers who already know the system.
- **quickstart vs api-getting-started vs sdk-getting-started**:
  quickstart gets anyone to the product's main feature fast; the
  getting-started types take developers from setup to a first working
  code example with one API or SDK (sdk-overview explains *what* the
  SDK is, not how to start).
- **user-personas vs user-goals-and-objectives**: both are pre-writing;
  personas define *who* the users are, goals and objectives define what
  they need to know and do.

## File roles

Each type dir holds `<role>_<type>.<ext>`. Not every type has all five.

| File | What it's for |
|---|---|
| `template_` | The raw outline, with embedded writing tips. Placeholders are in `{curly brackets}`; a `>` blockquote at top and bottom is TGDP boilerplate. |
| `guide_` | Why each section exists and how to fill it in. Read this first. |
| `process_` | Researching, writing, and *maintaining* this content type over time. |
| `resources_` | The research sources and inspiring real-world examples behind the template. |
| `example_` | The template filled in for The Chronologue, TGDP's model documentation project. |

`references/writing-tips.md` holds general writing guidelines
(language and tone, procedural steps, …) that apply to every type.

## Instructions

1. **Pick the type before writing anything.** Use the tables above.
   If you were invoked as `/write-good-docs <args>` and the first word
   names a content type (e.g. `how-to`, `readme`), use that type and
   treat the rest as the subject.
   If the request asks one doc to serve two reader goals (for example,
   a README that should also teach the product step by step), recommend
   separate docs and name their types, even when the user asked for
   one. Each template is designed around one reader goal, and a doc
   serving two serves both badly. One doc with a section for each goal
   is not a split. Explain why, then offer to draft each doc.
2. **Read `guide_` before `template_`.** The guide explains what each
   section must achieve; without it the template is just headings, and
   headings get filled with filler. Read `example_` too when one exists
   — it shows the intended depth and tone.
3. **Gather real facts first.** Fill sections from the actual project
   (code, CLI `--help`, config, existing docs, git history). Never
   invent commands, flags, API fields, versions, or URLs; if a fact is
   unknown, leave a clearly marked TODO and tell the user.
4. **Adapt the structure; don't transcribe it.** Drop optional sections
   that don't apply, merge thin ones, and rename headings to fit the
   project. The user's existing conventions (their style guide, doc
   framework, heading style, docs-site front matter) win over the
   template's when they conflict.
5. **Strip all template scaffolding.** Remove every `{placeholder}`,
   the instructional text, and TGDP's top/bottom `>` boilerplate
   (the "read the accompanying guide" and "Explore other templates"
   notes). Then run
   `scripts/check-leftovers.sh references/<type>/template_<type>.md <draft>`:
   it flags any placeholder from *that template* still in the draft and
   ignores fenced code, so real braces in JSON or code samples don't
   trip it. It can't see placeholders that span several lines in the
   template, or instructional text that doesn't use braces, so still
   reread the draft yourself.
6. **Don't paste guide prose into the doc.** The guides are advice to
   the writer, not content for the reader.
7. **Apply `writing-tips.md`**: consistent tone, spelled out acronyms on
   first use, single-sentence steps, chunked procedures, and the
   `Optional:` and `If …, then …` conventions.
8. **Check before you deliver.** Reread the draft against this list and
   fix anything that fails:
   - Every URL, command, flag, and environment variable appears in the
     project's files, or is marked TODO. Don't link to docs pages,
     package indexes, or repos you haven't seen; a broken link costs the
     reader more than a TODO does.
   - A procedure is one numbered list. A step that applies only in some
     cases starts with its condition ("If you use X, then …") so readers
     can skip it. Don't split alternatives into separate headings or
     "Option A/B" blocks; readers lose their place in the sequence.
   - Where two settings interact (one overrides another, one must run
     first), say which wins. That's the fact readers get wrong.
   - If the request mixed two reader goals, your answer recommends
     separate docs rather than one doc with sections (step 1).
   - The type-specific rules below hold.
9. **For reviews, compare against the guide.** When asked "is this doc
   good / missing anything", identify its type, then report which guide
   sections are missing, misplaced, or doing another type's job —
   ranked by reader impact — before rewriting anything.
10. **Use `process_` for lifecycle questions** (who owns the doc, when to
    update it, how to research it). `resources_` is further reading only;
    cite from it when the user wants sources.

## Type-specific rules

- **release-notes:** include only changes a user would notice. Leave out
  CI, tests, refactors, internal docs, and release chores, even if the
  commit log lists them; they belong in a changelog. Describe each fix
  by the symptom users saw, not the code change.
- **how-to:** one task, one numbered procedure, conditions first (see
  step 8). If the task has setup the reader may already have done, make
  it a prerequisite, not a step.
