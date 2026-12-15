# Maintaining Who to Ask

The Claude directory accepts only plain text, JSON, YAML and images from this repository, and its automated review turns away shell commands, so these steps are written out in words.

## Keep the shared references in sync

The canonical reference files are in `shared/`. Each skill keeps its own copy in its `references/` folder, so it still works when it's used on its own. After editing a file in `shared/`, copy it over the matching file in each skill that has one:

- `shared/profile-format.md` goes to the interview, import, find and maintain skills.
- `shared/taxonomy-rules.md` goes to all five skills.
- `shared/question-bank.md` goes to the interview and maintain skills.

## Build the skill zips

Some tools take one skill at a time as a zip file (Claude.ai's skill settings, or the Gemini app). Sync the references first. Then make one zip per folder in `skills/`, named after the folder, with the folder itself at the top level of the zip. Keep the zips in `dist/`, which git ignores, and attach them to each GitHub release.

## Before a release

- Raise `version` in `.claude-plugin/plugin.json` and in each skill's `SKILL.md` metadata.
- Move the Unreleased notes in `CHANGELOG.md` under the new version.
- Run Claude Code's plugin validator on the repository root.
- Put the setup steps for Claude Code, Claude.ai and other assistants in the release notes, since the README links there.
