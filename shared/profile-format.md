# Knowledge profile format

This is the reference for every Who to Ask profile. Skills that write or read profiles follow it exactly.

## Where profiles live

- `knowledge-base/`
  - `README.md`: How this knowledge base works and who maintains it
  - `./taxonomy.md`: The organization's expertise vocabulary
  - `profiles/`: Approved profiles, one file per person
  - `drafts/`: Profiles waiting for the person's approval
  - `sources/`: Optional, often restricted: raw inputs, one folder per person
  - `requests/`: Optional: log of "who knows" questions and outcomes
  - `templates/`: `templates/profile-template.md`, `templates/consent-template.md`

Paths in these references are relative to the knowledge base folder, so `./taxonomy.md` is the taxonomy file at its top level.

File names are the person's name in lowercase with hyphens: `profiles/dana-ortiz.md`. If two people share a name, add a distinguishing word: `profiles/sam-lee-finance.md`. The same name is used for the person's folder under `sources/`.

A profile stays in `drafts/` until the person approves it. Only then does it move to `profiles/`. Nothing in `drafts/` is used to answer "who knows" questions.

## Frontmatter

YAML between `---` lines at the top of the file. Dates are `YYYY-MM-DD`.

The frontmatter has to stay valid YAML, or tools that read it will fail. Two rules prevent almost every error: write any list whose items are longer than a few words as a block list (one `- item` per line), and put double quotes around any value or list item that contains a colon, a `#`, a comma inside an item, or quotation marks (use single quotes inside: `"'does this job make money' questions"`).

| Field | Required | Values and notes |
|---|---|---|
| `name` | yes | Full name as the person prefers it. Ask for a surname if you only have a first name |
| `role` | yes | Current title or role |
| `team` | | Department, team, or practice group |
| `relationship` | yes | `employee`, `contractor`, `advisor`, `alumni`, or `partner` |
| `status` | yes | `active`, `limited`, `inactive`, or `departed` |
| `status_note` | when status is not `active` | Why, and what is still useful (successors, contact openness) |
| `contact` | | Preferred work contact. Never a personal phone number unless the person asks |
| `location` | | City or time zone, if it matters |
| `years_experience` | | Number |
| `domains` | yes | Tier 1 terms from `./taxonomy.md` |
| `specialties` | | Tier 2 terms from `./taxonomy.md` |
| `experience_tags` | | Tier 3: specific things they have done (rules below) |
| `external_relationships` | | Kinds of outside organizations they have worked with directly |
| `languages` | | Spoken languages, with level if relevant |
| `credentials` | | Certifications, licenses, degrees |
| `open_to` | | Requests they welcome: quick questions, reviews, mentoring, project work |
| `avoid` | | Topics or work they would rather not be asked about |
| `sources` | yes | List of `{type, date}`. Types: `interview`, `transcript`, `written-answers`, `resume`, `linkedin`, `public`, `self-notes`, `check-in` |
| `consent` | yes | `{date, version, scope}`. Scope lists what was agreed, e.g. `[profile, ai-processing, internal-sharing, interview-recording, public-research]` |
| `reviewed_by_person` | yes | Date the person last approved the profile. Empty while in `drafts/` |
| `last_updated` | yes | Date anything last changed |
| `next_review` | yes | Date the next check-in is due. Default: six months after approval, or the interval set in the knowledge base README |
| `maintainer` | | Who looks after this profile, if not the person |

## Body

Use these headings, in this order. Leave a heading out only if there is nothing for it; never pad a section to fill it.

- `## Summary`: three to five sentences, third person, plain language. Who they are professionally and what they are the go-to person for.
- `## Deep expertise`: the two or three areas with the most hands-on knowledge. One short paragraph each, bold lead-in with the area name, then evidence: what they did, how often, at what scale, how recently.
- `## Stories`: specific situations. Each story has a bold title with a year, then Situation, What made it hard, What they did, Result, Advice. Advice uses the person's own words in quotes where possible.
- `## Things [first name] knows that most people don't`: niche skills, unusual combinations, institutional knowledge.
- `## Career history`: one line per role: organization, role, years, and one or two concrete responsibilities.
- `## Credentials and public work`: certifications, publications, talks, patents, open-source work, with where each one appeared.
- `## Working with [first name]`: how to approach them, what they welcome, what to avoid, availability.
- `## Follow-up questions`: only in drafts. Questions for the person about anything vague or contradictory. Remove when answered.
- `## Change log`: one line per change, newest first: `- YYYY-MM-DD: what changed (source).`

## Source markers

Every claim in the body ends with a marker for where it came from:

- `[interview YYYY-MM]` something the person said in an interview, check-in, or written answers
- `[resume]`, `[linkedin]` documents they provided
- `[public: where it appeared]` a public record
- `[inferred]` something you concluded that nobody stated directly

Keep `[inferred]` rare. The person confirms each one during review, after which it takes the marker of whatever confirmed it (usually `[interview YYYY-MM]`), or it is deleted. An approved profile should have no `[inferred]` markers left except taxonomy mappings the person has explicitly accepted.

## Experience tags

Each tag is a specific statement with a verb and an outcome, under about 20 words. "Moved a 40-person warehouse team from paper picking to handheld scanners with no shipping downtime" is a tag. "Change management" is not; that belongs in specialties. Write tags only for things a source actually states.

## What never goes in a profile

Health, family details, compensation, performance ratings, disciplinary matters, political or religious views, and confidential details of customers, clients, or deals. Describe customers and deals in general terms ("a large regional hospital", "a contract renewal worth several million"). If any of this comes up in an interview or document, leave it out without comment.

## Rules for anyone writing a profile

1. Use only what the sources say. Do not fill gaps with plausible guesses.
2. Mark every claim with its source.
3. Use existing taxonomy terms. Propose new Tier 2 terms in `./taxonomy.md` under `## Pending suggestions`, never inside the profile.
4. Do not judge skill levels. Record what the person did and said; the reader decides.
5. The person reviews and approves before the profile leaves `drafts/`.

## Short example

In the example below, each line starts with > only to set it apart from these instructions. The real file has no >.

> ---
> name: Dana Ortiz
> role: Senior Operations Manager
> team: Operations
> relationship: employee
> status: active
> contact: Team chat (Dana Ortiz)
> location: Denver (US Mountain time)
> years_experience: 14
> domains: [Operations & Supply Chain, Finance & Accounting]
> specialties: [Vendor management, Inventory planning, Process redesign]
> experience_tags:
>   - Moved a 40-person warehouse team from paper picking to handheld scanners with no shipping downtime
>   - Renegotiated the three largest supplier contracts after a 20% price increase
> external_relationships: [freight carriers, contract manufacturers]
> languages: [English, Spanish (fluent)]
> credentials: [APICS CPIM]
> open_to: [quick questions, process reviews, mentoring]
> avoid: [IT system administration]
> sources:
>   - {type: interview, date: 2026-03-14}
>   - {type: resume, date: 2026-03-02}
> consent: {date: 2026-03-01, version: "1.0", scope: [profile, ai-processing, internal-sharing]}
> reviewed_by_person: 2026-03-20
> last_updated: 2026-03-20
> next_review: 2026-09-20
> ---
>
> ## Summary
> Dana runs day-to-day operations for the company's two warehouses and is the
> person to ask about supplier negotiations, inventory planning, and getting a
> team through a process change without losing output. [interview 2026-03]
>
> ## Stories
> **Price increases from three suppliers at once (2024).**
> Situation: ... What made it hard: ... What Dana did: ... Result: ...
> Advice: "Get your usage data in order before the first call. Suppliers
> assume you don't know your own volumes." [interview 2026-03]
>
> ## Change log
> - 2026-03-20: Approved by Dana (interview, resume).
