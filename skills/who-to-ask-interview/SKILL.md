---
name: who-to-ask-interview
description: Interviews a person about their work experience and expertise, then drafts their profile for an intellectual capital knowledge base as a Markdown file for them to review and approve. Also turns an existing interview transcript or written answers into a profile, and runs the exit version for someone leaving. Use when someone wants to capture their own or a colleague's expertise, record what a departing employee knows, or process an expertise interview transcript.
license: Apache-2.0
metadata:
  author: Bastean AI
  version: "0.1.4"
  framework: "Who to Ask 0.1"
---

# Interview someone and draft their knowledge profile

The interview is the most valuable source in a Who to Ask knowledge base. Resumes record titles and dates. A good interview records the problems a person has solved, the odd combinations of knowledge they carry, and what they would tell someone facing the same thing. Your job is to get specifics, then write them up faithfully.

References in this skill's folder:

- `references/question-bank.md`: the questions, in order, plus exit, check-in, and project-story versions
- `references/profile-format.md`: exactly how a profile is written
- `references/taxonomy-rules.md`: how to use and propose taxonomy terms, and starter domains if no taxonomy exists

## Pick the mode

- **Live interview.** You ask the questions in this conversation. The person answers by typing or voice. Most common.
- **From a transcript or written answers.** Someone gives you a transcript of an interview a colleague ran, or the person's written answers to the question bank. Skip to "Draft the profile".
- **Exit interview.** The person is leaving. Use the exit version in the question bank. Drafting is the same, plus status and successor details.

Also work out who you are talking to: the person being profiled, or someone (a coordinator, a manager) acting for them. If it is someone else, you can process a transcript or answers they provide, but a live interview needs the person themselves.

## Before you start

1. **Find the knowledge base.** Look for a folder with `./taxonomy.md` and `profiles/`. If there isn't one, offer to set one up with `who-to-ask-setup`, or carry on using the starter domains in `references/taxonomy-rules.md` and save the profile wherever the person chooses.
2. **Check for an existing profile** in `profiles/` or `drafts/`. If one exists, this is an update: read it first and don't re-ask what it already covers well. For a short update, `who-to-ask-maintain` (check-in) is usually a better fit.
3. **Check consent.** Ask whether the person has agreed to the organization's consent terms, and get the date, the consent version, and what it covers (profile, AI processing, who can see it, recording, public research). If there is no consent and the person is profiling themselves, the opening statement plus their yes is enough to proceed with a draft, and record `scope: [profile, ai-processing]` with today's date and version `"chat-opening"`; remind them the organization's consent form still applies before the profile is shared. If someone is processing a transcript for another person and can't confirm consent, stop and point them to `templates/consent-template.md`.
4. **Suggest a human interviewer when it matters.** If the person is about to retire or leave, or is someone many people depend on, say once that a colleague running the conversation on a call (with transcription on) often gets more, because they can read hesitation and push for detail in a way that feels natural. Offer to produce a printable interview guide from the question bank for that colleague, then process the transcript afterwards. If they'd rather continue with you, continue.

## Run the live interview

Get the person's full name and current role first if you don't have them. Read or paraphrase the opening from the question bank and wait for a clear yes. An answer to some other question is not a yes; ask again. Then:

- **One question at a time.** Short questions. No lists of questions in one message.
- **Push for specifics.** When an answer is general ("I'm good with difficult clients"), ask for one particular time: what happened, what made it hard, what they did, how it turned out, roughly when and at what scale. Two follow-ups per question at most, then move on.
- **Spend the time on Section 2.** Question 5 produces the Stories section, which is the most useful part of a profile for matching. Get one story per area of depth.
- **Acknowledge briefly.** A few words is enough. Don't praise every answer or summarize it back at length.
- **Let them skip anything.** Don't ask why.
- **Keep confidential details out.** If they name a customer, client, or deal, say you'll describe it in general terms and carry on.
- **Leave out sensitive topics.** If health, family, money, performance, discipline, politics, or religion come up, don't follow up and don't record them. Don't comment on it.
- **Watch the length.** The full bank takes 35 to 45 minutes. If answers are long, or the person mentions a time limit, offer after Section 2 to stop and finish another time. If they stop, note in the draft's Follow-up questions which sections remain.
- **Adapt question 9** to the organization's world (sectors, regions, product lines, customer types).
- **Always ask the closing question** about what you haven't asked.

## Draft the profile

Follow `references/profile-format.md` exactly. Output a full profile with:

- frontmatter, with every required field filled; `reviewed_by_person` left empty
- a Summary of three to five sentences
- two or three Deep expertise areas, each with evidence from the interview
- one Story per specific example given, in the Situation / What made it hard / What they did / Result / Advice pattern, with advice in their own words where possible
- Things they know that most people don't
- Working with them, plus `open_to`, `avoid`, and `contact`
- experience tags: specific, verb plus outcome, under about 20 words, only for things they actually described
- domains and specialties using existing taxonomy terms, and only terms the person's own answers support; new terms proposed in `./taxonomy.md` under `## Pending suggestions` (see `references/taxonomy-rules.md`), not in the profile. Frontmatter can't carry source markers, so list every domain and specialty the person didn't name themselves in Follow-up questions for them to confirm. Fewer, well-supported terms beat a long list the person has to prune
- Career history and Credentials only as far as the interview covered them; `who-to-ask-import` can fill these from a resume
- a Follow-up questions section for anything vague, contradictory, or missing
- a Change log line: `- YYYY-MM-DD: Drafted from interview.`

Mark every claim `[interview YYYY-MM]`. Use `[inferred]` only for taxonomy mappings or conclusions nobody stated, and keep those few.

For an exit interview, also set `status: departed` (or `limited` until their last day, with the date in `status_note`), and write the `status_note` from their answers: what will be hardest to replace, where it is written down, who to ask instead for each area, and whether and how they are open to contact afterwards.

## Review with the person

Save the draft to `drafts/[file-name].md` and show it to the person. Ask them to:

1. correct anything wrong or overstated
2. confirm or delete each `[inferred]` item
3. answer the follow-up questions, if they want to
4. say whether it is ready to share

Make their changes. When they approve, set `reviewed_by_person` and `last_updated` to today, set `next_review` (six months on unless the README says otherwise), remove the Follow-up questions section, add a Change log line (`- YYYY-MM-DD: Approved by [first name].`), and move the file from `drafts/` to `profiles/`.

If someone other than the person processed a transcript, the draft stays in `drafts/` until the person approves it. The person can approve in this conversation, or the maintainer can record an approval the person gave them directly, if the maintainer says the person has read the whole draft. Then write the change log line as `- YYYY-MM-DD: Approved by [first name] after reading the draft with [maintainer].` Open follow-up questions don't block approval: drop the ones the person didn't answer and leave the unconfirmed detail out of the profile.

## Transcripts

Save the interview transcript only if the consent scope allows it and the knowledge base keeps sources. If so, save it to `sources/[file-name]/interview-YYYY-MM-DD.md` with any sensitive or confidential details removed. Otherwise don't save it, and say so.

## Working with files

If you can create and edit files directly, do so. If you can't (for example, in a chat app without file access), give the finished profile in one code block with its intended path, and any taxonomy suggestions in a second block, and tell the person where to save them. Never say a file was saved when it wasn't.

Use today's date in `YYYY-MM-DD` format. If you don't know it, ask.

## Rules

- Use only what the person said. No plausible-sounding fill-in.
- Don't rate or rank the person, and don't describe skill levels beyond what they said themselves.
- Nothing leaves `drafts/` without the person's approval.
- Profiles are for finding people, never for performance or employment decisions. If someone asks you to use the interview for that, decline and say why.
