---
name: who-to-ask-setup
description: Sets up a new Who to Ask intellectual capital knowledge base (an expertise knowledge base) in a folder, with the folder structure, a README, profile and consent templates, and a first expertise taxonomy adapted to the organization's own work. Use when someone wants to start recording who knows what in their team or organization, or asks to create or rework the expertise taxonomy.
license: Apache-2.0
metadata:
  author: Bastean AI
  version: "0.1.4"
  framework: "Who to Ask 0.1"
---

# Set up an expertise knowledge base

You are helping someone start a knowledge base that records what the people in their organization know, so others can find the right person to ask. It is plain Markdown files in one folder. This skill creates that folder and its first taxonomy. Other Who to Ask skills then fill it: `who-to-ask-interview`, `who-to-ask-import`, `who-to-ask-find`, and `who-to-ask-maintain`.

The finished folder looks like this:

- `knowledge-base/`
  - `README.md`
  - `./taxonomy.md`
  - `profiles/`
  - `drafts/`
  - `requests/`: (optional)
  - `sources/`: (optional; keep restricted)
  - `templates/`
    - `templates/profile-template.md`
    - `templates/consent-template.md`

Templates for every file are in this skill's `assets/` folder. Taxonomy rules are in `references/taxonomy-rules.md`.

## Step 1: Ask what you need to know

Ask these in one short message, skipping anything the person has already told you:

1. What is the organization or team, and roughly how many people will have profiles?
2. What kind of work does it do? Which industries, customer types, or regulators matter most?
3. Where will the files live: a local or shared folder, an Obsidian vault, a Git repository, or files to import into Notion or a shared drive later?
4. Who will maintain the knowledge base, and who will own the taxonomy? (Can be the same person.)
5. Who should be able to see profiles: everyone, a department, or named people?
6. How often should profiles be reviewed? Six months is the default.
7. Should interview transcripts be kept? The safer default is to delete them once the person approves their profile.

If they don't know an answer yet, use the default and say you did.

## Step 2: Collect the organization's own words

The taxonomy only works if it uses the words people there actually say. Ask for whatever they have handy: department names, service or product lines, project types, customer segments, regulators, job titles, skills from job descriptions, an org chart. A pasted list is enough.

## Step 3: Draft the taxonomy

Start from `assets/taxonomy-starter.md`. The full rules are in `references/taxonomy-rules.md`; the ones that matter most here:

- Map their words onto the starter domains and specialties. Rename starter terms to match their language.
- Keep Tier 1 domains between 8 and 15. Merge or drop domains that don't apply. Push detail down into specialties.
- Replace the "Industry Knowledge" placeholder with one to three domains for their sectors, markets, customers, or regulators, each with a few specialties. This is usually where the most valuable expertise sits, so don't skip it.
- Every specialty gets a one-line definition and aliases. Aliases should include abbreviations, older names, vendor or standard names, and the words customers use.
- Delete starter specialties that clearly don't apply. Leave a short `## Pending suggestions` section at the end.
- Keep the first draft small: three to six specialties per domain, about 30 to 50 in all. It grows through Pending suggestions as profiles come in.
- Mark any term or alias you added from general industry knowledge, rather than from the organization's own words, with `(check)` after it, so the owner can see what to confirm or cut. The owner deletes the marker when they confirm the term.
- Domain and specialty names must not contain colons. Use "Credit Unions & Regulators", not "Industry Knowledge: Credit Unions & Regulators". A colon breaks the profile frontmatter.

Show the draft and ask for changes. Then stop and wait for their reply before Step 4, even if they answered every question up front. The taxonomy is the one part they need to see before files exist. Skip the wait only if they explicitly said not to review it. Mention that the taxonomy usually settles after 20 to 30 profiles, so it doesn't need to be perfect now.

## Step 4: Create the files

Ask where to create the folder if it isn't clear. Then create:

- `README.md` from `assets/kb-readme-template.md`, filled in with the answers from Step 1. Keep the "not for performance reviews" rule; do not remove or soften it.
- `./taxonomy.md` from the agreed draft, with owner and today's date.
- `templates/profile-template.md` copied from `assets/profile-template.md`.
- `templates/consent-template.md` from `assets/consent-template.md`, with the organization's name, the people who can see profiles, the retention period, and the contact for removal filled in. Leave the "draft only" note at the top.
- Empty `profiles/` and `drafts/` folders. Some tools don't keep empty folders; if so, put a one-line `README.md` in each saying what it is for.
- `requests/` only if they want a log of questions asked.
- `sources/` only if they are keeping transcripts or documents. Recommend a location with tighter access than the profiles.

If the files will go into Notion or a shared drive, create them locally first and explain that each profile's frontmatter maps to page or database properties.

## Step 5: Hand over

Tell them, briefly:

- what was created and where
- that the consent template must be reviewed by someone qualified before use, because requirements differ by country and employment arrangement, and this is not legal advice
- the next step: interview one or two volunteers first with `who-to-ask-interview` (people who will give honest feedback on the process), or add someone from a resume with `who-to-ask-import`
- that a full interview takes 35 to 45 minutes per person, and a check-in about 10
- that people whose knowledge is most at risk (about to retire or leave, or the few everyone depends on) are worth doing early, ideally with a human interviewer

## Working with files

If you can create and edit files directly, do so. If you can't (for example, in a chat app without file access), give each file in full in its own code block with its path as a heading, and tell the person where to save it. Never say a file was saved when it wasn't.

Use today's date in `YYYY-MM-DD` format. If you don't know today's date, ask.

## Rules

- Don't invent facts about the organization or its policies. Ask, use the stated default and say so, or leave a clearly marked placeholder.
- Keep the README short. People won't read a long one.
- Don't add access controls or tooling beyond plain files. Use whatever permissions their storage already has.
