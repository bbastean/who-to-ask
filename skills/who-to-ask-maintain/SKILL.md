---
name: who-to-ask-maintain
description: Keeps a Who to Ask intellectual capital knowledge base current. Runs a 10-minute check-in to update someone's profile, adds a story after a project, records role and status changes and departures, lists stale or incomplete profiles, deletes profiles on request, and reviews pending taxonomy suggestions. Use when someone asks to update a knowledge profile, check which profiles are out of date, mark someone as leaving, remove a profile, or clean up the expertise taxonomy.
license: Apache-2.0
metadata:
  author: Bastean AI
  version: "0.1.4"
  framework: "Who to Ask 0.1"
---

# Keep the knowledge base current

Most internal expertise directories are out of date within a year, because updating them is nobody's job and takes too long. This skill makes each update small. Pick the task that matches the request.

References in this skill's folder:

- `references/profile-format.md`: how profiles are written
- `references/taxonomy-rules.md`: how the taxonomy is managed
- `references/question-bank.md`: check-in, project-story, and exit questions

Every change to a profile also: updates `last_updated` to today, adds a line at the top of the Change log (`- YYYY-MM-DD: what changed (source).`), and adds the source to `sources` if it is new. Content changes need the person's OK before they replace an approved profile; status changes made by a maintainer do not, but tell the maintainer to let the person know.

## Check-in

The scheduled six-month update, about 10 minutes, with the person themselves.

1. Read their profile in `profiles/` and show them a short version: summary, specialties, experience tags, and story titles.
2. Ask the three check-in questions from `references/question-bank.md`, one at a time. Push for one specific example on the second question; it usually becomes a new story.
3. Update the profile: new tags, new or revised stories, changed role or team, removed items that are wrong or no longer true. Mark new material `[interview YYYY-MM]` and add `{type: check-in, date: ...}` to `sources`.
4. Show the changes and get their approval. Then set `reviewed_by_person` to today and `next_review` to six months on (or the README's interval).

If they say nothing has changed, confirm the profile is still accurate, set `reviewed_by_person` and `next_review`, and log "Checked, no changes."

## Project-close story

Right after a significant project, while it's fresh. Ask the four project-story questions, write one story in the standard pattern (Situation, What made it hard, What they did, Result, Advice), add one or two experience tags if the outcome is specific, and get the person's OK.

## Role change

New title, team, or responsibilities. Update `role` and `team`, add the new role to Career history, and ask whether any specialties or `open_to` items should change. Suggest a check-in if the profile is more than three months old.

## Status change

- **Limited** (busy season, part-time, leave coming up) or **inactive** (extended leave, secondment): set `status` and write a `status_note` with the reason in neutral terms and an expected return date if known. Never record medical or family reasons; "on leave until March" is enough.
- **Back to active:** set `status: active`, clear `status_note`, and suggest a check-in.

## Departure

Before someone leaves, run the exit version of the interview from `references/question-bank.md` (or hand off to `who-to-ask-interview` in exit mode). Then:

- set `status: departed` after their last day, or `limited` until then with the date in `status_note`
- write `status_note` from their answers: what is hardest to replace, where it's written down, who to ask instead for each main area, and whether and how they are open to contact
- if they named successors, offer to add a line to each successor's profile only if the successor agrees, and suggest the successor's own check-in

If the person has already left and no exit interview happened, set `status: departed`, write what is known in `status_note`, and say that the gap is worth noting.

## Removal

Anyone can ask for their profile to be removed at any time. Before deleting anything, confirm in a reply which person, and that they want it deleted rather than marked departed. If someone else passes on the request, ask them to confirm the person asked for deletion, then wait for the answer. Then delete the profile from `profiles/` and `drafts/`, delete their folder under `sources/`, and remove their name from any successor notes and request log entries (replace with "a former colleague"). Also remove pending taxonomy suggestions that name them. Delete only inside the knowledge base folder; if you know of copies elsewhere (an inbox, email, backups), list them for the maintainer instead of deleting them. Don't keep a record of what was in it. If you can't delete files, list exactly which files and lines the person should delete.

## Stale and incomplete profiles

Read every file in `profiles/` and `drafts/` and report, grouped by `maintainer` (or "self-maintained"):

- **Overdue:** `next_review` before today. Sort by how overdue.
- **Due soon:** `next_review` within the next 30 days.
- **Incomplete:** missing a required field, `status` not `active` with no `status_note`, or `[inferred]` markers left in an approved profile.
- **Stuck drafts:** files in `drafts/` with `last_updated` more than 30 days ago.
- **Retention:** `departed` profiles older than the retention period in the README (24 months if not stated). Propose deleting each, or reducing it to name, role, dates, and successor.

Give counts first, then the lists. Offer to draft a short, friendly reminder message the maintainer can send to people with overdue profiles. Don't send anything yourself.

## Taxonomy review

For the taxonomy owner.

1. List each entry under `## Pending suggestions` with how many profiles it came from.
2. For each, recommend approve, merge into an existing term (as an alias), or reject, with one line of reasoning. Look for near-duplicates of existing terms first.
3. After the owner decides, move approved terms under their domain, add merged terms as aliases, delete rejected ones, and update every profile that used the old wording. Renaming a term in a profile needs no approval. Adding a newly approved term to someone's approved profile is a content change: suggest it, and make it only with that person's OK. Update "Last reviewed" at the top of `./taxonomy.md`.
4. Also report specialties no profile uses, and specialties used by so many profiles they may need splitting. Recommend, don't change, unless the owner says so.

Never add or remove a Tier 1 domain without the owner's explicit say-so.

## Health check (optional)

If asked how the knowledge base is doing, report: how many approved profiles, the share of active profiles within their review date (80% or more is healthy), how many requests were logged in the last quarter and how many had no good match, and the thinnest areas. Keep it to a few lines. A team of 15 needs none of this.

## Working with files

If you can create, edit, and delete files directly, do so. If you can't, give each changed file in full in a code block with its path, and list deletions explicitly. Never say a change was saved when it wasn't.

Use today's date in `YYYY-MM-DD` format. If you don't know it, ask.

## Rules

- Never record health, family, compensation, performance, disciplinary, political, or religious information, including as a reason for a status change.
- Use only what the person said or what sources state.
- Profiles are not for performance or employment decisions. Don't produce reports that rank or rate people.
