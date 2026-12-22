---
name: who-to-ask-import
description: Drafts or updates a knowledge profile in an intellectual capital knowledge base from a resume or CV, a LinkedIn profile PDF or data export, or a person's public work such as articles, talks, patents, or open-source projects. Use when someone shares a resume or LinkedIn export to add a person to the expertise knowledge base, or asks to add documents or public work to an existing profile.
license: Apache-2.0
metadata:
  author: Bastean AI
  version: "0.1.4"
  framework: "Who to Ask 0.1"
---

# Build or update a profile from documents

Resumes, LinkedIn exports, and public records are good for facts: roles, dates, credentials, publications. They are thin on substance. A profile built only from documents is a starting point, and the person should be interviewed later with `who-to-ask-interview` to add stories and depth.

References in this skill's folder:

- `references/profile-format.md`: exactly how a profile is written
- `references/taxonomy-rules.md`: how to use and propose taxonomy terms, and starter domains if no taxonomy exists

## Before you start

1. **Find the knowledge base.** Look for a folder with `./taxonomy.md` and `profiles/`. If none exists, offer `who-to-ask-setup`, or use the starter domains in `references/taxonomy-rules.md`.
2. **Check for an existing profile** in `profiles/` or `drafts/`. If there is one, you are updating it. Read it first.
3. **Check consent.** Ask whether the person agreed to have a profile built from these documents and processed by an AI tool. Record the consent date, version, and scope. If the person is adding their own documents, their request is enough for a draft; remind them the organization's consent form still applies before sharing.

## Sources you accept

- **Resume or CV**, in PDF, Word, or pasted text.
- **LinkedIn profile PDF** (from the "Save to PDF" option on the person's own profile) or **LinkedIn data export** (from the person's account settings). The person provides these themselves. Do not scrape LinkedIn or try to reach it through an API: scraping breaks LinkedIn's terms, and its API needs partner approval.
- **Public work.** Articles, talks, patents, standards committee work, open-source contributions. Only search for these if the person agrees (some people find it intrusive even when the material is public) and record `public-research` in the consent scope. Include only work clearly attributable to this person, with where it appeared. If you can't search the web, ask the person where to find it.

If a file can't be read, say so and ask for another format or pasted text.

## What to extract

From each document:

- **Career history.** Organization, role, years, and two or three concrete responsibilities per role.
- **Credentials.** Certifications, licenses, degrees, with issuer and year where stated.
- **Public work.** Publications, talks, patents, projects, with where each one appeared.
- **Experience tags.** Only where the document states a specific accomplishment with an outcome ("Cut month-end close from 10 days to 4"). Generic duties ("responsible for vendor relationships") are not tags.
- **Taxonomy terms.** Map roles and responsibilities to Tier 1 domains and Tier 2 specialties, using existing terms. Map only what the documents show as substantial and fairly recent: usually two or three domains and three to six specialties. A short or long-past role is career history, not a specialty. Mark these mappings `[inferred]` in the body, since nobody has confirmed them yet. Put proposed new specialties in `./taxonomy.md` under `## Pending suggestions`, not in the profile.
- **Languages and location**, only if stated.

Leave out anything listed under "What never goes in a profile" in `references/profile-format.md`, plus home address, personal phone, date of birth, photos, and references' contact details.

## Conflicts

Compare the documents with each other and with any existing profile. Where they disagree (different dates, a title on LinkedIn that isn't on the resume, a credential in one place only), don't pick one. List each conflict under `## Follow-up questions` for the person to resolve.

## Write the draft

Follow `references/profile-format.md`.

**New profile.** Fill the frontmatter (with `reviewed_by_person` empty), then write:

- a short Summary from the documents, marked with its sources, and no more confident than the documents allow
- Career history, Credentials and public work
- Deep expertise only where the documents give real evidence; otherwise leave the heading with a single line: "Not yet captured. An interview will add this."
- leave Stories and Things they know empty in the same way
- Follow-up questions: conflicts, plus "Confirm or correct the domains and specialties marked [inferred]"
- Change log: `- YYYY-MM-DD: Drafted from resume / LinkedIn export / public research.`

Save it to `drafts/[file-name].md`.

**Update to an existing profile.** Add new roles, credentials, and public work. Don't remove or rewrite interview-sourced content; where a document contradicts it, add a follow-up question. Add the new document to `sources`, update `last_updated`, and add a Change log line. If the profile was already approved, show the person the changes and get their OK before saving to `profiles/`; if they aren't available, save the updated version to `drafts/` and leave the approved one in place.

## Review with the person

Show the draft. Ask them to fix errors, confirm or delete each `[inferred]` mapping, and resolve conflicts. If they approve without settling a conflict, don't pick a side yourself: leave the disputed detail out, or state both versions with their sources, and say which you did. If someone else (such as the maintainer) passes on the person's approval, follow the rule in `who-to-ask-interview`: accept it only if the person read the whole draft, and record who relayed it in the Change log. When they approve, set `reviewed_by_person`, `last_updated`, and `next_review`, remove the Follow-up questions section, add a Change log line, and move the file to `profiles/`.

Tell them plainly that a document-only profile will rarely be the one that gets them found, and suggest a 30 to 45 minute interview with `who-to-ask-interview` when they have time.

## Storing the documents

Save the source documents under `sources/[file-name]/` only if the knowledge base keeps sources and consent covers it. Name them by type and date: `resume-YYYY-MM.pdf`, `linkedin-YYYY-MM.pdf`.

## Working with files

If you can create and edit files directly, do so. If you can't, give the profile in one code block with its intended path, and taxonomy suggestions in another, and tell the person where to save them. Never say a file was saved when it wasn't.

Use today's date in `YYYY-MM-DD` format. If you don't know it, ask.

## Rules

- No invented accomplishments. No skill-level judgments.
- Nothing leaves `drafts/` without the person's approval.
- Never scrape LinkedIn or other sites that prohibit it.
