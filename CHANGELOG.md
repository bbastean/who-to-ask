# Changelog

## 0.1.4 (2026-12-16)

- License changed from MIT to the Apache License 2.0. Added a `NOTICE` file crediting Brian Bastean, Bastean AI Consulting; updated the license field in plugin.json and each skill, the README and the framework doc. Versions 0.1.3 and earlier stay under MIT for copies obtained then.
- The README and docs no longer carry setup or shell commands, which the Claude directory's automated review turns away. Setup steps now live in each GitHub release's notes, and docs/maintaining.md describes the maintenance steps in words.
- Removed web addresses from the plugin's text outside the README, which the directory's automated review turns away once a plugin is live: the example contact is now a team chat handle instead of an email address, PRIVACY.md points to the README for links, and docs/maintaining.md no longer names a website.
- Rewrote the format examples without code blocks, which the directory's automated review also turns away in a live plugin's updates. Folder layouts are now nested lists, file examples are set off with a > at the start of each line, and placeholders use [square brackets] instead of angle brackets. The profile and taxonomy formats themselves are unchanged.
- File names in the plugin's text now carry a folder (`./taxonomy.md`, `profiles/dana-ortiz.md`), because the directory's review reads a bare lowercase name such as taxonomy.md as a web address.

## 0.1.3 (2026-12-15)

- Removed the unused SVG copy of the icon, which the directory's automated review can't check, and pointed plugin.json's `icon` field at the PNG.

## 0.1.2 (2026-12-15)

- The directory and Claude Code now show the name as "Who to Ask" (`displayName`).
- Added a privacy policy (`PRIVACY.md`), linked from plugin.json and the README.

- The import and interview skill descriptions now name the intellectual capital knowledge base, like the other three.
- New icon: a question mark whose dot is a person.
- The maintenance scripts are now commands in `docs/maintaining.md`, since the Claude directory doesn't accept script files.

## 0.1.1 (2026-12-13)

Renamed from ICKB to Who to Ask. The plugin is now `who-to-ask` and the skills are `who-to-ask-setup`, `-interview`, `-import`, `-find` and `-maintain`.

Fixes from testing on ten synthetic employees in three organizations.

- `who-to-ask-setup` waits for the taxonomy to be reviewed before creating files, keeps the first taxonomy smaller, marks terms it added from general knowledge with `(check)`, and never uses colons in term names.
- `who-to-ask-interview` waits for a clear yes before starting, asks for the person's full name, maps only taxonomy terms the person's answers support, and lists the rest as questions. A maintainer can record an approval the person gave in person after reading the whole draft.
- `who-to-ask-import` maps fewer, better-supported terms and doesn't settle conflicting dates or titles on its own.
- `who-to-ask-find` gives only reasons a profile states, uses one fit label per person, caps resume-only evidence at partial, and doesn't name people whose profiles are still drafts.
- `who-to-ask-maintain` confirms before deleting a profile, deletes only inside the knowledge base, and asks before adding new taxonomy terms to someone's approved profile.
- Profile format: rules that keep frontmatter valid YAML.
- New icon (PNG and SVG).

## 0.1.0 (2026-12-12)

First release.

- Five skills: `who-to-ask-setup`, `who-to-ask-interview`, `who-to-ask-import`, `who-to-ask-find`, `who-to-ask-maintain`.
- Profile format, taxonomy rules, and interview question bank as shared references.
- Starter taxonomy, profile and consent templates, knowledge base README template.
- Example knowledge base with one fictional profile.
- Framework document, version 0.2.
