---
title: Who to Ask Framework
version: 0.2.1
date: 2026-12-16
author: Bastean AI
status: Framework behind the Who to Ask skills in this repository
license: Apache-2.0 (see LICENSE and NOTICE)
---

# Who to Ask Framework

Who to Ask is an intellectual capital knowledge base: a way to record what the people in an organization know and find the right person to ask. It was first drafted under the working name Intellectual Capital Knowledge Base (ICKB).

Version 0.2.1. December 2026.

## 1. What this is

Every organization runs partly on knowledge that lives in people's heads. Who handled the last vendor dispute. Who has rebuilt a month-end close from scratch. Who knows how the old billing system really works. When someone needs that knowledge, they usually find it by asking around, and the answer depends on who they happen to ask. When the person who remembers leaves, the trail goes cold.

The Who to Ask framework is a simple, repeatable way to write that knowledge down and find it again. It has three parts:

1. A **knowledge profile** for each person: one Markdown file that records what they know, with the evidence behind it.
2. An **expertise taxonomy**: a short, shared vocabulary for describing areas of knowledge, which each organization adapts to its own work.
3. A set of **capture and retrieval routines** that Claude runs: interviewing a person, turning a resume or LinkedIn export into a draft profile, and answering "who knows about X?" across all profiles.

It is built to run on plain files and an ordinary Claude subscription. There is no server, database, or paid search service. Profiles can sit in a shared folder, an Obsidian vault, a Git repository, or be imported into Notion.

### Who it is for

Any organization, or team inside one, that has more expertise than any single person can keep track of. The design target is roughly 10 to 300 people. It works for employees, contractors, advisors, and alumni, in any industry.

### What it is not

It is not a document management system, a wiki of procedures, or an HR performance tool. It answers "who knows" and "what do they know," then points you to the person. It does not rate people, and it should never be used for performance reviews or headcount decisions (see Section 9).

## 2. Design principles

**Plain files first.** Each profile is a Markdown file with YAML frontmatter. Anyone can read it without special software, and nothing is locked into a vendor. If a better tool comes along, the files move with you.

**Evidence over labels.** "Knows procurement" tells you little. "Renegotiated the three largest supplier contracts in 2024 after a 20% price increase, and got two of them back to prior terms" tells you who to call. Every expertise claim in a profile should trace back to a source: something the person said, a document, or a public record.

**The interview is where the value is.** Resumes and LinkedIn pages record job titles and credentials. They rarely record the specific problems a person has solved or the odd combinations of knowledge they carry. A structured conversation is the only reliable way to get that, so the framework treats the interview as the primary source and documents as supporting ones.

**The person owns their profile.** People review their profile before it is shared and can correct or remove it. This is partly an ethics point and partly a practical one: profiles that people trust are profiles people keep current.

**Light upkeep or it dies.** Most internal expertise directories fail because nobody updates them. The framework keeps the required fields few, makes updates cheap (a 10-minute check-in, not a re-interview), and flags stale profiles automatically.

## 3. How the files are organized

- `knowledge-base/`
  - `README.md`: How this knowledge base works, who maintains it
  - `./taxonomy.md`: The organization's expertise vocabulary (Section 5)
  - `profiles/`
    - `profiles/dana-ortiz.md`: One file per person, approved by them
    - `profiles/sam-lee.md`
    - `...`
  - `drafts/`: Profiles waiting for the person's approval
  - `sources/`: Optional; raw inputs, one folder per person
    - `dana-ortiz/`
      - `sources/dana-ortiz/resume-2026-03.pdf`
      - `sources/dana-ortiz/linkedin-2026-03.pdf`
      - `sources/dana-ortiz/interview-2026-03-14.md`
  - `requests/`: Optional; log of "who knows" questions and outcomes
  - `templates/`
    - `templates/profile-template.md`
    - `templates/consent-template.md`

The `sources` folder is optional because it often holds the most sensitive material (full interview transcripts). Some organizations will keep it in a restricted location separate from the profiles, or delete transcripts once the profile is approved. Section 9 covers this.

File names use the person's name in lowercase with hyphens. If two people share a name, add a distinguishing word (`profiles/sam-lee-finance.md`).

## 4. The knowledge profile

A profile has two parts. The YAML frontmatter holds short, structured facts that are useful for filtering. The Markdown body holds the narrative: the evidence, stories, and specifics that make the profile worth reading.

### 4.1 Frontmatter fields

Required fields are marked. Everything else is optional and can be dropped if an organization does not need it.

| Field | Required | Type | Description |
|---|---|---|---|
| `name` | Yes | text | Full name as the person prefers it |
| `role` | Yes | text | Current title or role |
| `team` | | text | Department, team, or practice group |
| `relationship` | Yes | choice | `employee`, `contractor`, `advisor`, `alumni`, or `partner` |
| `status` | Yes | choice | `active`, `limited`, `inactive`, or `departed` (Section 8) |
| `status_note` | | text | Required when status is not `active`. Why, and anything useful for the future |
| `contact` | | text | Preferred way to reach them (work email, chat handle). Never personal phone numbers unless the person asks |
| `location` | | text | City or time zone, if it matters for the work |
| `years_experience` | | number | Total years of professional experience |
| `domains` | Yes | list | Tier 1 areas from `./taxonomy.md` |
| `specialties` | | list | Tier 2 areas from `./taxonomy.md` |
| `experience_tags` | | list | Tier 3: short, specific statements of things they have done |
| `external_relationships` | | list | Types of outside organizations they have worked with directly (e.g. "state regulators", "enterprise retail buyers") |
| `languages` | | list | Spoken languages, with level if relevant |
| `credentials` | | list | Certifications, licenses, degrees |
| `open_to` | | list | Kinds of requests they welcome (quick questions, reviews, mentoring, project work) |
| `avoid` | | list | Topics or kinds of work they would rather not be asked about |
| `sources` | Yes | list | What the profile was built from, each with type and date |
| `consent` | Yes | object | Date, version of consent text, and scope (Section 9) |
| `reviewed_by_person` | Yes | date | Last date the person approved the profile |
| `last_updated` | Yes | date | Last date anything changed |
| `next_review` | Yes | date | When the next check-in is due |
| `maintainer` | | text | Who looks after this profile, if not the person |

### 4.2 Body sections

The body uses fixed headings so Claude and people can both find things quickly.

**Summary.** Three to five sentences on who this person is professionally and what they are the go-to person for. Written in third person, plain language.

**Deep expertise.** The two or three areas where the person has the most hands-on knowledge. For each, a short paragraph of evidence: what they have done, how often, at what scale, how recently.

**Stories.** Specific situations they handled. Each story follows the same short pattern: the situation, what made it hard, what they did, how it turned out, and what they would tell someone facing the same thing. Stories are the most useful part of a profile for matching, because requests are usually described as problems ("we need someone who has dealt with X"), and stories are written the same way.

**Things they know that most people don't.** Niche skills, unusual combinations ("accountant who can also write SQL against the old ERP"), and institutional knowledge such as how a legacy process came to be.

**Career history.** Brief list of roles, organizations, and dates. Pulled mainly from the resume or LinkedIn.

**Credentials and public work.** Certifications, publications, talks, patents, open-source work, with where each one appeared.

**Working with them.** How they like to be approached, what they are open to, what they would rather avoid, availability notes.

**Change log.** One line per update: date, what changed, source.

### 4.3 Evidence and confidence

Each claim in the body should be traceable. The convention is a short source marker at the end of a sentence or paragraph:

- `[interview 2026-03]` for something the person said
- `[resume]`, `[linkedin]` for documents they provided
- `[public: where it appeared]` for public records
- `[inferred]` for something Claude concluded but nobody stated directly

`[inferred]` claims should be rare, and the person should confirm or delete them during review. A profile that is mostly inference is a guess, not a record.

Self-reported expertise is still self-reported. The framework does not try to verify skill levels, and the retrieval routine says so when it matters (Section 7.2).

### 4.4 Example profile (fictional)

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
>   - Renegotiated three largest supplier contracts after a 20% price increase
>   - Built the first rolling 13-week cash forecast for operations
> external_relationships: [freight carriers, contract manufacturers]
> languages: [English, Spanish (fluent)]
> credentials: [APICS CPIM]
> open_to: [quick questions, process reviews, mentoring]
> avoid: [IT system administration]
> sources:
>   - {type: interview, date: 2026-03-14}
>   - {type: resume, date: 2026-03-02}
>   - {type: linkedin, date: 2026-03-02}
> consent: {date: 2026-03-01, version: "1.0", scope: [profile, interview-recording, ai-processing, internal-sharing]}
> reviewed_by_person: 2026-03-20
> last_updated: 2026-03-20
> next_review: 2026-09-20
> ---
>
> ## Summary
> Dana runs day-to-day operations for the company's two warehouses and is the
> person to ask about supplier negotiations, inventory planning, and getting a
> team through a process change without losing output. Before joining, Dana
> spent six years in contract manufacturing, so also knows the supplier side of
> the table. [resume] [interview 2026-03]
>
> ## Deep expertise
> **Supplier negotiation.** Led every major supplier renegotiation since 2022...
>
> ## Stories
> **Price shock from three suppliers at once (2024).**
> Situation: ... What made it hard: ... What Dana did: ... Result: ...
> Advice: "Get your usage data in order before the first call. Suppliers
> assume you don't know your own volumes." [interview 2026-03]
>
> ## Things Dana knows that most people don't
> ...
>
> ## Career history
> ...
>
> ## Credentials and public work
> ...
>
> ## Working with Dana
> Prefers a short message with context first, then a call if needed...
>
> ## Change log
> - 2026-03-20: Profile approved by Dana.
> - 2026-03-14: Built from interview, resume, LinkedIn export.

## 5. The expertise taxonomy

The taxonomy is a shared vocabulary that keeps profiles consistent enough to search and filter. Without it, one profile says "procurement," another "purchasing," and a third "sourcing," and nobody finds all three.

### 5.1 Three tiers

| Tier | What it describes | How it is managed | Example |
|---|---|---|---|
| 1. Domains | Broad areas of work | Fixed list of 8 to 15, changed rarely | Finance & Accounting |
| 2. Specialties | Specific areas inside a domain | Controlled list that grows through review | Revenue recognition |
| 3. Experience tags | Specific things a person has done | Free text, written per person | Led the switch to a new revenue standard across 12 product lines |

Tiers 1 and 2 live in `./taxonomy.md`. Tier 3 lives only in profiles, because it describes individual experience and would be unmanageable as a central list.

### 5.2 Starter domains

The framework ships with a general starter list. It is a starting point, not a standard. Most organizations will rename, merge, or replace some of these.

- Strategy & Leadership
- Finance & Accounting
- Sales & Business Development
- Marketing & Communications
- Customer Service & Success
- Operations & Supply Chain
- Product Management
- Engineering & Technology
- Data & Analytics
- People & Culture (HR)
- Legal, Risk & Compliance
- Research & Development
- Project & Change Management
- Industry Knowledge (a placeholder: replace with the sectors, markets, or customer types your organization works in)

The last entry matters more than it looks. In most organizations the most valuable expertise is industry-specific: knowing how a particular regulator thinks, how a certain customer segment buys, how a specific material behaves. Generic domains cannot capture that, so each organization should add its own industry domains and specialties early.

### 5.3 Format of the taxonomy file

Each Tier 2 entry has a name, a one-line definition, and aliases. Aliases are the main thing that makes plain-text search work, because they catch the different words people use for the same thing.

In the example below, each line starts with > only to set it apart from these instructions. The real file has no >.

> ## Finance & Accounting
>
> ### Revenue recognition
> Definition: Deciding when and how revenue is recorded under the applicable accounting standards.
> Aliases: rev rec, ASC 606, IFRS 15, revenue accounting
>
> ### Cash forecasting
> Definition: Short- and medium-term projection of cash in and out.
> Aliases: cash flow forecast, 13-week cash, liquidity planning

A final section, `## Pending suggestions`, holds new Tier 2 terms that Claude proposed during profile building. They sit there until a taxonomy owner approves, merges, or rejects them.

### 5.4 Customizing the taxonomy

A practical way to build the first version, in about an hour:

1. Start from the starter list in 5.2.
2. Collect the words your organization already uses: department names, service lines, project types, skills listed in job descriptions.
3. Ask Claude to map those words onto the starter list, propose Tier 2 specialties, and flag gaps.
4. Have one or two people who know the organization well edit the result. Keep Tier 1 short; push detail down into Tier 2.
5. After the first 10 profiles, review the pending suggestions and adjust. The taxonomy usually settles after 20 to 30 profiles.

### 5.5 Who owns the taxonomy

Name one taxonomy owner (or a small group). They approve new Tier 2 terms, merge duplicates, and retire terms nobody uses. Review pending suggestions monthly at first, then quarterly.

### 5.6 A trade-off worth knowing

There is no settled answer on how strict a skills vocabulary should be. A tightly controlled list makes filtering and reporting reliable but tends to miss new or unusual expertise, and people stop updating it when their skill isn't on the list. Free tagging captures more but drifts into synonyms and duplicates within months. The three-tier design is a compromise: controlled at the top for consistency, free at the bottom for detail, with aliases and Claude's language understanding bridging the two. Organizations that need formal skills reporting (for workforce planning, for example) may want a stricter Tier 2, possibly aligned with a published skills framework. Small teams can be looser.

## 6. Capturing knowledge

There are five possible sources for a profile. Only the interview is essential; the rest fill in background.

| Source | What it gives you | Effort | Reliability |
|---|---|---|---|
| Structured interview | Stories, tacit knowledge, preferences | 30 to 45 minutes of the person's time | High for specifics; self-reported |
| Resume or CV | Career history, credentials, dates | Minutes | Good for facts; thin on substance |
| LinkedIn export | Same as resume, plus public activity | Minutes | Good for facts; often out of date |
| Public research | Publications, talks, patents, open-source | 15 to 30 minutes | Factual but incomplete |
| Self-written notes | Anything the person wants to add | Up to the person | Varies |

### 6.1 The structured interview

The interview is a conversation built around a fixed question bank (Appendix A). It can run in one of three ways:

- **Claude interviews the person directly.** The person opens Claude with the plugin added and answers questions in chat or by voice. Claude asks follow-ups, then drafts the profile. This costs nothing beyond the subscription and needs no coordinator.
- **A colleague interviews, Claude processes.** A coordinator runs the conversation on a video call with transcription turned on, then gives the transcript to Claude to draft the profile.
- **Self-guided written answers.** The person fills in the question bank in a document, and Claude drafts from it. Fastest, but answers tend to be shorter and less specific.

Which is best is a real judgment call. A human interviewer builds trust, picks up hesitation, and pushes for specifics in a way that feels natural. That matters most for senior or skeptical people. A Claude-led interview is consistent, available anytime, and some people are more candid with it because no colleague is listening. Its follow-ups can feel mechanical, and it cannot read the room. The framework recommends the Claude-led interview as the default because it removes the coordinator bottleneck, which is the most common reason these programs stall, and suggests a human interviewer for people whose knowledge is most at risk (those about to retire or leave, or the handful everyone already depends on).

Interview rules, whichever way it runs:

- Get consent before starting (Section 9).
- Ask for specific examples, not general descriptions. "Tell me about a time" beats "are you good at."
- Do not ask about confidential client or customer details. If a story needs them, record it in general terms ("a large retail customer").
- Keep it under 45 minutes. A second short session is better than one long one.
- End by asking what was missed.

### 6.2 Resume or CV

The person provides a resume in PDF or Word. Claude extracts career history, credentials, education, and any accomplishments that are concrete enough to keep. Claude maps roles and responsibilities to Tier 1 and Tier 2 terms, marking those mappings `[inferred]` until the person confirms them. The resume prompt specification is in Appendix B.

### 6.3 LinkedIn export

Two practical routes, both done by the person themselves:

- The profile's "Save to PDF" option, which gives a one-page summary of experience, education, and skills.
- LinkedIn's account data export, which gives more detail as data files.

Either is fine. Scraping LinkedIn or using its API is not part of this framework; the API needs partner approval, and scraping breaks LinkedIn's terms. The export is treated like a resume, and where the two conflict, Claude flags it for the person instead of picking one.

### 6.4 Public research

Optional. Claude (with web search) or a coordinator looks for published articles, conference talks, patents, standards committee work, open-source contributions, and similar public records. Only work clearly attributable to the person goes in, with where it appeared. Ask the person before doing this: some people are fine with it, others find it intrusive even when the material is public.

### 6.5 Turning sources into a profile

Whatever the source, Claude follows the same rules when drafting:

1. Use only what the sources say. Do not fill gaps with plausible guesses.
2. Mark every claim with its source (Section 4.3).
3. Use existing taxonomy terms where they fit. Propose new Tier 2 terms in `./taxonomy.md` under "Pending suggestions" instead of inventing them inside the profile.
4. Write experience tags as specific statements with a verb and an outcome, under about 20 words each.
5. Leave out anything sensitive: health, family, compensation, performance ratings, and confidential details of customers or deals.
6. Produce a draft for the person to review. Nothing is shared until they approve it.

## 7. Finding knowledge

### 7.1 The questions people actually ask

The retrieval routine is built for four kinds of question:

- **Who knows about X?** "Who has dealt with a customs audit?" The core use.
- **Who can help with this situation?** A longer description of a problem, matched against stories and expertise.
- **What does this person know?** A quick read of one profile, for someone about to reach out.
- **Where are we thin?** No good match exists, so what expertise is the organization missing?

Two more are useful once there are 30 or more profiles: browsing by domain or specialty, and suggesting a small group of people whose knowledge complements each other for a project.

### 7.2 How a match is answered

When asked "who knows about X," Claude:

1. Restates the need in one line, and asks one clarifying question only if the request is too vague to search.
2. Searches profiles using the taxonomy (including aliases), experience tags, and stories. Inactive and departed people are left out unless the asker includes them.
3. Returns up to five people, best first. For each:
   - **Fit:** strong, partial, or stretch.
   - **Why:** two or three specific reasons, each quoting or citing the profile ("Renegotiated three supplier contracts after a 20% price increase [interview 2026-03]").
   - **Gaps:** anything relevant the profile doesn't show.
   - **How to reach them:** from the profile, including anything in `avoid` or `open_to`.
4. Says plainly if nobody is a good fit, and names what expertise is missing.
5. Notes when a profile is overdue for review, since the information may be stale.

This framework labels matches with three plain categories rather than a score from 0 to 100. A numeric score suggests a precision that profile-based matching does not have, and people tend to read 78 versus 82 as a real difference. Some users prefer numbers for sorting; if so, a score can be added, but it should always come with the reasons.

Claude must not invent expertise that is not in a profile, and must not rank people on anything other than relevance to the request.

### 7.3 Where retrieval runs

All of these work within a standard Claude subscription. Exact limits depend on the plan and change over time, so treat the numbers below as rough guidance and check current plan details.

- **Claude Projects.** Upload the profiles and `./taxonomy.md` as project knowledge and ask questions in chat. Simplest option for small teams. Profiles must be re-uploaded when they change.
- **Claude with folder access (Cowork or Claude Code).** Claude reads the `knowledge-base` folder directly, so it always sees the latest files and can also write profiles back. Best fit for the plugin.
- **Obsidian.** The folder works as an Obsidian vault as-is. Frontmatter fields become filterable properties, so people can also browse without Claude.
- **Notion.** Profiles import as pages and frontmatter maps to database properties. Retrieval then runs through Claude's Notion connector. Round-tripping edits back to Markdown is clumsier than the other options.
- **Shared drive (Google Drive, SharePoint, Dropbox).** Works as storage. Retrieval goes through Claude's connector for that drive or a synced local folder.

### 7.4 Scale limits

Plain files and Claude's reading work well up to a few hundred profiles. A profile of 800 to 1,500 words is roughly 1,000 to 2,000 tokens, so 100 profiles fit comfortably in Claude's working context. Past a few hundred, Claude has to search and read selectively, and match quality depends more on good taxonomy terms and aliases. Organizations much larger than that will eventually want a proper search index. The file format does not need to change for that; the profiles can be loaded into one later.

## 8. Keeping profiles current

### 8.1 Status values

| Status | Meaning | Shown in search? |
|---|---|---|
| `active` | Available and current | Yes |
| `limited` | Available but with constraints (busy season, part-time, on leave soon) | Yes, with a note |
| `inactive` | Temporarily unavailable (extended leave, secondment) | Only if asked |
| `departed` | No longer with the organization | Only if asked |

Any status other than `active` needs a `status_note`. For departed people, the note should say what is still useful: where they went (if they agreed to share it), whether they are open to contact, and who inherited their knowledge.

### 8.2 Triggers for an update

- **Scheduled check-in.** Every six months by default. Claude shows the person their profile and asks three questions: what has changed, what new problems have you worked on, and is anything here wrong or out of date. About 10 minutes.
- **Role change.** New job, new team, or promotion.
- **Project close.** After a significant project, add a story while it is fresh. This is the single best habit for keeping profiles useful.
- **Departure.** Before someone leaves, run a short exit version of the interview focused on what only they know and who should be asked instead. Then set status to `departed`.
- **Correction.** Anyone who spots an error tells the maintainer or the person.

### 8.3 Staleness

A profile is stale when `next_review` has passed. Claude flags stale profiles when it uses them in a match, and the plugin includes a routine that lists all stale profiles so a maintainer can follow up. Six months suits most organizations; fast-moving teams may prefer three, and stable ones twelve.

### 8.4 Removal and retention

People can ask for their profile to be removed at any time, and it should be deleted, not just set to `departed`. Departed profiles are kept only as long as the organization's own data retention policy allows; 24 months is a common default, after which they are deleted or reduced to name, role, dates, and successor. Raw interview recordings should be deleted once the transcript is checked; transcripts can be deleted once the profile is approved, unless the person agrees otherwise.

### 8.5 Request log (optional)

Recording each "who knows" request, who was suggested, and whether it helped gives the organization two things over time: evidence the system is used, and a list of questions nobody could answer, which shows where knowledge is missing. Keep entries short and free of confidential detail.

## 9. Consent, privacy, and responsible use

Profiles contain personal information. Handling it carelessly is the fastest way to kill trust in the whole program, and in some places it breaks the law.

### 9.1 Consent

Before capturing anything, the person agrees in writing (an email reply is enough for many organizations; a signed form for others) to:

- having a profile created from the sources listed
- recording and transcribing the interview, if it is recorded
- processing of their documents and interview by an AI tool
- who will be able to see the profile
- how long it will be kept, and how to have it removed

Appendix C has a plain-language consent template. It is a starting point only. Requirements differ by country and by employment relationship (data protection law such as the GDPR in Europe, state privacy laws in the US, works council agreements in some countries), and an organization should have someone qualified review it before use. This framework is not legal advice.

### 9.2 Participation should be voluntary

People should be able to decline without consequence. A knowledge base built from coerced interviews will be thin and defensive. If participation is expected as part of a role, say so openly rather than presenting it as optional.

### 9.3 What never goes in a profile

Health information, family details, compensation, performance ratings, disciplinary matters, political or religious views, and confidential details about customers, clients, or deals. If any of these come up in an interview, they are left out of the profile and removed from the transcript.

### 9.4 Who can see what

Small teams often let everyone see every profile. Larger organizations may want profiles visible to all staff while transcripts and source files are limited to the maintainer. Use whatever access controls your storage already offers (folder permissions, vault sharing settings). The framework does not add its own access layer.

### 9.5 Not a performance tool

Profiles describe self-reported knowledge to help people find each other. They are not assessments. Using them to rate, rank, or make employment decisions about people is outside the purpose people consented to, would make the data unreliable (people would start writing for their manager instead of their colleagues), and may create legal exposure. State this in the knowledge base's README.

### 9.6 AI processing

When profiles are built and searched with Claude, the content passes through Anthropic's service under the organization's Claude plan terms. Organizations should check that this fits their own data policies, particularly for anything confidential. People should be told this in the consent text.

## 10. Limits and honest trade-offs

- **It depends on people taking part.** The interview is the most valuable source and the most fragile. Expect some people to decline or give thin answers. Start with volunteers and people whose knowledge is most at risk.
- **Self-report is uneven.** Some people undersell themselves; others overstate. The framework records what people say with sources, and lets the asker judge. It does not try to verify skill.
- **Upkeep is the usual failure point.** Most expertise directories decay within a year. The scheduled check-in and project-close stories are there to prevent that, but they need someone to own them.
- **Plain files have a ceiling.** Past a few hundred people, a search index helps (Section 7.4).
- **AI drafts can be wrong.** Claude can misread a transcript or over-generalize. The person's review before sharing is the safeguard, and it should not be skipped.

## 11. Measuring whether it works

Simple measures, checked quarterly:

| Measure | Healthy sign |
|---|---|
| Coverage | Most of the people you intended to include have an approved profile |
| Freshness | At least 80% of active profiles are within their review date |
| Use | "Who knows" questions are asked regularly; count them in the request log if kept |
| Usefulness | When asked, most people say the suggested person helped |
| Time to find someone | Shorter than before; ask a few frequent users |
| Gaps found | Requests with no good match are logged and reviewed |

These are suggestions, not targets. A team of 15 needs none of this formality.

## 12. The Who to Ask skills

This section maps the framework to the skills in this repository.

| Skill | Does | Framework sections |
|---|---|---|
| `who-to-ask-setup` | Creates the folder structure, README, templates, and a first taxonomy from the starter list and the organization's own terms | 3, 5 |
| `who-to-ask-interview` | Runs the structured interview (or processes a transcript), drafts the profile, proposes taxonomy terms, asks the person to review | 4, 6.1, 6.5 |
| `who-to-ask-import` | Drafts or updates a profile from a resume, LinkedIn export, or public research | 6.2 to 6.5 |
| `who-to-ask-find` | Answers "who knows about X," single-profile lookups, and gap questions | 7 |
| `who-to-ask-maintain` | Runs check-ins, lists stale profiles, handles status changes and departures, reviews pending taxonomy suggestions | 5.5, 8 |

Setup and maintenance are separate skills so that each one stays short and loads only when needed.

## Appendix A: Interview question bank

Timings assume a 35 to 45 minute session. The interviewer, human or Claude, should ask for a specific example whenever an answer is general.

**Opening (read or paraphrase to the person)**

"Thanks for doing this. The aim is to record what you know in more depth than your resume shows: problems you've solved, things you've learned the hard way, and what people should come to you for. I'll draft a profile from this, and you'll review it before anyone else sees it. You can skip any question. Avoid naming confidential customers or deals; general terms are fine. Is it OK to go ahead?"

**Section 1: Career shape (5 minutes)**

1. Walk me through your career in two or three minutes. What were the main chapters?
2. What's the common thread across those chapters?
3. What do people already come to you for?

**Section 2: Depth (15 to 20 minutes)**

4. What are the two or three areas where you have the most hands-on knowledge? Think about what you actually know how to do, not job titles.
5. For each: tell me about a specific situation that was hard. What made it difficult? What did you do? How did it turn out?
6. What do you know how to do that most people in your field don't?
7. Is there a process, system, or relationship here that you understand better than almost anyone? How did that come about?
8. What's a mistake you've seen people make repeatedly in your area, and what would you tell them?

**Section 3: Context (5 to 10 minutes)**

9. What kinds of organizations, markets, or customers have you worked with? (Adapt to the organization: sectors, regions, product lines, customer types.)
10. Which outside groups have you worked with directly: regulators, partners, suppliers, industry bodies, communities?
11. Which other functions or departments have you worked closely with?
12. Any tools, methods, or standards you know particularly well?

**Section 4: Working with you (5 minutes)**

13. What kinds of requests are you happy to get: quick questions, reviews, mentoring, joining a project?
14. Anything you'd rather not be asked about?
15. What's the best way to reach you, and when are you hardest to reach?

**Closing**

16. What haven't I asked that someone should know about you?

**Exit version (for people leaving)**

Replace Section 4 with:

- What do you know that will be hardest to replace?
- Where is it written down, if anywhere?
- Who should people ask instead of you, for each of your main areas?
- Are you open to being contacted after you leave, and how?

**Six-month check-in (10 minutes)**

- Here's your profile. What's changed?
- What new problems have you worked on since we last spoke? Tell me about one.
- Is anything here wrong or out of date?

## Appendix B: Processing specifications

These describe what Claude should produce from each source. The skills contain the working instructions; these are the specifications they meet.

**B.1 From a resume or LinkedIn export**

Input: one resume or export, the current `./taxonomy.md`, and the existing profile if there is one.

Output: a draft or update to the profile, with:

- career history (organization, role, dates, two or three concrete responsibilities each)
- credentials, education, and public work, with where each one appeared
- Tier 1 and Tier 2 terms, using existing taxonomy terms where they fit, marked `[inferred]`
- proposed new Tier 2 terms, added to "Pending suggestions" in `./taxonomy.md`, not to the profile
- experience tags only where the document states a specific accomplishment
- a list of conflicts with the existing profile or between documents, for the person to resolve

Rules: no invented accomplishments, no skill-level judgments, no personal details beyond those in Section 4.1.

**B.2 From an interview or transcript**

Input: the transcript or chat, the current `./taxonomy.md`, and any existing profile.

Output: a full profile draft, with:

- summary (three to five sentences)
- two or three deep expertise areas, each with evidence from the interview
- stories in the situation / difficulty / action / result / advice pattern, one per specific example given
- "things they know that most people don't"
- external relationships, working preferences, open-to and avoid lists
- Tier 3 experience tags (specific, verb plus outcome, under about 20 words)
- Tier 1 and Tier 2 terms and proposed new terms, as in B.1
- a short list of follow-up questions for anything vague or contradictory

Rules: quote the person's own words for advice and key claims where possible; strip anything listed in Section 9.3; mark everything `[interview [date]]`.

**B.3 Match answer**

Input: a request, the profiles, and `./taxonomy.md`.

Output: as described in Section 7.2: up to five people with fit, cited reasons, gaps, and contact notes, or a clear "no good match" with the missing expertise named.

Rules: cite only what is in profiles; exclude inactive and departed people unless asked; flag stale profiles; never rank on anything other than relevance to the request.

## Appendix C: Consent template (plain-language draft)

*Draft only. Have it reviewed by someone qualified for your jurisdiction and employment arrangements before use.*

**Knowledge profile consent**

[Organization] is building a knowledge base so colleagues can find people with the experience they need. With your agreement, we will create a knowledge profile for you.

**What we'll use:** [your resume / your LinkedIn export / a conversation about your work / publicly available work such as articles or talks]. Delete any that don't apply.

**Recording:** If the conversation is recorded, the recording will be deleted once the transcript is checked. The transcript will be deleted once you approve your profile, unless you agree otherwise.

**AI tools:** Your documents and conversation will be processed using [Claude, by Anthropic] to draft your profile.

**Who can see it:** [all staff / your department / named maintainers]. Your profile will not be used for performance reviews or employment decisions.

**Your control:** You review your profile before anyone else sees it. You can ask to change or remove it at any time by contacting [name or address]. If you leave [Organization], your profile will be [deleted / kept for up to 24 months with your contact preferences], then deleted.

**Taking part is voluntary.** [If participation is expected in your role, say so here instead.]

I agree to the above.

Name: ____________________  Date: ____________

## Revision history

| Version | Date | Change |
|---|---|---|
| 0.1 | 2026-12-12 | First general framework, adapted from a client-specific plan. |
| 0.2 | 2026-12-12 | Skill names finalized; `drafts/` folder added so unapproved profiles stay out of search; MIT license. |
| 0.2.1 | 2026-12-16 | License changed from MIT to Apache 2.0, with a NOTICE file. |
