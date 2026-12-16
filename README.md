# Who to Ask

A free, open intellectual capital knowledge base: capture what your people know, then find the right person to ask.

Every organization runs partly on knowledge that lives in people's heads: who handled the last vendor dispute, who has rebuilt a month-end close from scratch, who understands how the old billing system really works. People find that knowledge by asking around, and the answer depends on who they happen to ask. When the person who remembers leaves, the trail goes cold.

Who to Ask is a free set of AI skills that writes that knowledge down and finds it again. It interviews people about what they've actually done, turns resumes and LinkedIn exports into draft profiles, and answers "who knows about X?" with named people, the evidence behind each suggestion, and how to reach them.

Everything is plain Markdown files in one folder. There is no server, database, or subscription beyond the AI assistant you already use. The folder works as-is in a shared drive, a Git repository, or an Obsidian vault, and imports into Notion.

It is built for teams and organizations of roughly 10 to 300 people, in any industry.

## The five skills

| Skill | What it does | Ask it something like |
|---|---|---|
| `who-to-ask-setup` | Creates the knowledge base folder, README, consent and profile templates, and an expertise taxonomy adapted to your organization | "Set up a knowledge base for our 40-person engineering consultancy" |
| `who-to-ask-interview` | Interviews a person one question at a time (35 to 45 minutes), drafts their profile, and walks them through approving it. Also processes transcripts and runs exit interviews | "Interview me for the knowledge base" / "Turn this interview transcript into a profile" |
| `who-to-ask-import` | Drafts or updates a profile from a resume, a LinkedIn PDF or data export, or public work | "Add Sam Lee from this resume" |
| `who-to-ask-find` | Answers "who knows about X?" with up to five people, each labeled strong, partial, or stretch fit, with cited reasons and gaps. Also summarizes one person and shows where expertise is thin | "Who has dealt with a customs audit?" / "Where are we thin?" |
| `who-to-ask-maintain` | Six-month check-ins, project stories, role and status changes, departures, removals, stale-profile reports, and taxonomy review | "Which profiles are overdue?" / "Sam is leaving in March" |

## How a profile works

Each person gets one Markdown file with YAML frontmatter for structured facts (role, domains, specialties, contact, review dates) and a body with fixed sections: summary, deep expertise, stories, things they know that most people don't, career history, credentials, and how to work with them.

Every claim carries a source marker, such as `[interview 2026-03]`, `[resume]`, or `[inferred]`, so anyone can see where it came from. The person reviews and approves their profile before anyone else sees it. See [`examples/knowledge-base/`](examples/knowledge-base/) for a fictional example, and [`docs/framework.md`](docs/framework.md) for the full framework.

## Get it

Who to Ask is a plugin for Claude Code and the Claude desktop app, and a set of five skills for Claude.ai and other assistants. The setup steps for each are in the notes of the [latest release](https://github.com/bbastean/who-to-ask/releases/latest), and each release has the five skill zips attached.

The plugin works best where Claude can read and write a folder on your computer (Claude Code, or Cowork in the desktop app), because it can then keep profiles up to date itself. On Claude.ai, Claude gives you each profile as a file to save, and you add profiles to a Claude Project's files so it can search them.

The skills follow the open [Agent Skills](https://agentskills.io) format: each is a folder with a `SKILL.md` file and plain Markdown references, with no tool-specific code. Several other assistants can load them directly, and the rest can use them as pasted instructions with some loss. See [Using Who to Ask with other assistants](#using-who-to-ask-with-other-assistants) below.

## Quick start

1. Add the plugin and open a folder where the knowledge base should live.
2. Say "Set up a Who to Ask knowledge base." Answer the questions and adjust the taxonomy it proposes.
3. Have the consent template reviewed by someone qualified for your country and employment arrangements.
4. Interview two or three volunteers: "Interview me for the knowledge base." Fix whatever feels wrong about the process before going wider.
5. Ask "Who knows about ...?" and see what comes back.
6. Once a month, ask "Which profiles are overdue?" and "Review the pending taxonomy suggestions."

Start with the people whose knowledge is most at risk: those about to retire or leave, and the handful everyone already depends on. For them, consider having a colleague run the interview on a call with transcription on, then give the transcript to `who-to-ask-interview`. A person picks up hesitation and builds trust in a way an AI interviewer can't, and that matters most with senior or skeptical people.

## Using Who to Ask with other assistants

As of December 2026, support for the Agent Skills format looks like this. Check your tool's current documentation, because this changes month to month.

| Assistant | How to load Who to Ask | Notes |
|---|---|---|
| Claude Code, Claude desktop app | Add as a plugin (see above) | Full support, including folder access |
| Claude.ai | Upload each skill zip as a custom skill | Skills load automatically; no folder access, so you save files yourself |
| OpenAI Codex, Gemini CLI, Cursor, GitHub Copilot (VS Code) | Copy the five folders from `skills/` into the tool's skills folder (each tool documents its own path) | These read `SKILL.md` natively and have folder access |
| Gemini app | Upload each skill zip, or the `SKILL.md`, as a Skill | Google replaced Gems with Skills that use the `SKILL.md` format, rolling out to personal accounts from late 2026 and to Workspace accounts in 2027. No folder access |
| ChatGPT and others without skill support | Paste one skill's `SKILL.md` and its `references/` files into a project's or custom assistant's instructions and files | Works, with the losses below |

What you lose without native skill support:

- **Automatic selection.** A native skills tool reads each skill's description and loads the right one when you ask. With pasted instructions, you either set up one assistant per skill or say which routine you want. Pasting all five into one set of instructions works poorly; they are long and the routines start to blur.
- **File access.** Without access to a folder, the assistant can't read the knowledge base or save profiles. You upload profiles to search them and copy drafts back by hand. Search quality depends on how many files the tool will read at once.
- **Consistency across models.** The skills were written for Claude. Other models that support skills should follow them, but the parts that need judgment, such as pushing for specific examples in an interview or refusing to fill gaps with guesses, vary by model. Read the first few profiles closely whichever assistant you use.
- **Web search** for public research, where the tool lacks it. `who-to-ask-import` will ask for links instead.

## Privacy and responsible use

Profiles contain personal information. The skills are written to protect it, and the folder's README states the rules, but the organization running the knowledge base is responsible for how it's used.

- Taking part should be voluntary, and people approve their own profile before it's shared.
- Profiles never contain health, family, compensation, performance, disciplinary, political, or religious information, or confidential customer and deal details.
- **Profiles are for finding people, not evaluating them.** Using them for performance reviews, ranking, pay, or employment decisions is outside what people agreed to, makes the data unreliable, and may create legal exposure. The skills decline requests like that.
- Anyone can have their profile deleted at any time.
- Content passes through your AI provider's service under your account's terms. Check that fits your data policies.

The consent template in `skills/who-to-ask-setup/assets/` is a plain-language starting point, not legal advice. See [PRIVACY.md](PRIVACY.md) for the plugin's privacy policy.

## Limits

- It depends on people taking part. Expect some to decline or give thin answers.
- Profiles record what people say about themselves. Nothing is verified.
- Upkeep is where expertise directories usually fail. The check-ins and stale-profile reports help, but someone has to own them.
- Plain files and an AI assistant work well up to a few hundred profiles. Beyond that, you'll want a search index; the file format doesn't need to change for that.
- AI drafts can be wrong. The person's review is the safeguard. Don't skip it.

## Repository layout

```
.claude-plugin/        plugin and marketplace manifests
skills/                the five skills, each self-contained
shared/                canonical copies of the reference files used by several skills
docs/framework.md      the full Who to Ask framework
docs/maintaining.md    syncing shared/ into the skills, and building zips
examples/              a small fictional knowledge base
```

Edit reference files in `shared/`, then copy them into the skills as described in [docs/maintaining.md](docs/maintaining.md). Each skill carries its own copy so it still works when uploaded on its own.

## About

Who to Ask is published by [Bastean AI](https://bastean.com), which helps organizations put AI to work on real operational problems. If you'd like help rolling this out, adapting it to your industry, or connecting it to the systems you already use, get in touch at [bastean.com](https://bastean.com).

## License

Created by Brian Bastean, PharmD, RPh, MBA, Founder and Managing Director of Bastean AI Consulting ([bastean.com](https://bastean.com)). Licensed under the Apache License 2.0: you may use, modify and share it, including commercially. Copies and adaptations must keep the license and the attribution in `NOTICE`, and modified files must say they were changed. See [LICENSE](LICENSE) and [NOTICE](NOTICE).

Versions 0.1.3 and earlier were released under the MIT License. Copies obtained under those versions keep those terms.
