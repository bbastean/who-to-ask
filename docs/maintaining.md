# Maintaining Who to Ask

The Claude directory accepts only Markdown, text, JSON, YAML and images from this repository, so the maintenance commands live here instead of in script files. Run them from the repository root.

## Sync the shared references

The canonical reference files are in `shared/`. Each skill keeps its own copy in `references/`, so it still works when it's uploaded on its own. After editing a file in `shared/`, copy it into the skills that use it:

```bash
for s in who-to-ask-interview who-to-ask-import who-to-ask-find who-to-ask-maintain; do
  mkdir -p "skills/$s/references" && cp shared/profile-format.md "skills/$s/references/"
done
for s in who-to-ask-setup who-to-ask-interview who-to-ask-import who-to-ask-find who-to-ask-maintain; do
  mkdir -p "skills/$s/references" && cp shared/taxonomy-rules.md "skills/$s/references/"
done
for s in who-to-ask-interview who-to-ask-maintain; do
  mkdir -p "skills/$s/references" && cp shared/question-bank.md "skills/$s/references/"
done
```

## Build the skill zips

For tools that take one skill upload at a time (Claude.ai Settings > Capabilities > Skills, or the Gemini app), build one zip per skill in `dist/`, which git ignores. Sync the references first.

```bash
rm -rf dist && mkdir -p dist
for dir in skills/*/; do
  name="$(basename "$dir")"
  (cd skills && zip -qr "../dist/$name.zip" "$name")
done
ls dist
```

Attach the zips to each GitHub release.

## Before a release

- Raise `version` in `.claude-plugin/plugin.json`.
- Move the Unreleased notes in `CHANGELOG.md` under the new version.
- Run `claude plugin validate .`
