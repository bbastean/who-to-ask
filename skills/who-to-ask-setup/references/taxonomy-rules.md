# Expertise taxonomy rules

The taxonomy is the shared vocabulary that keeps profiles searchable. Without it, one profile says "procurement", another "purchasing", a third "sourcing", and nobody finds all three.

## Three tiers

| Tier | Describes | Managed how | Lives in |
|---|---|---|---|
| 1. Domains | Broad areas of work | Fixed list of 8 to 15, changed rarely | `./taxonomy.md` |
| 2. Specialties | Specific areas inside a domain | Controlled list that grows through review | `./taxonomy.md` |
| 3. Experience tags | Specific things one person has done | Free text, per person | Profiles only |

## Format of the taxonomy file

In the example below, each line starts with > only to set it apart from these instructions. The real file has no >.

> # Expertise taxonomy
>
> Owner: [name]. Last reviewed: YYYY-MM-DD.
>
> ## Finance & Accounting
>
> ### Revenue recognition
> Definition: Deciding when and how revenue is recorded under the applicable accounting standards.
> Aliases: rev rec, ASC 606, IFRS 15, revenue accounting
>
> ### Cash forecasting
> Definition: Short- and medium-term projection of cash in and out.
> Aliases: cash flow forecast, 13-week cash, liquidity planning
>
> ## Pending suggestions
>
> ### [Proposed term] (under [Domain])
> Definition: [one line]
> Aliases: [comma-separated]
> Proposed: YYYY-MM-DD, from the profile of [name]

Names of domains and specialties never contain a colon, because profiles list them in YAML. Each Tier 1 domain is a `##` heading. Each Tier 2 specialty is a `###` heading under its domain, with a one-line definition and aliases. Aliases do most of the work in search, because they catch the different words people use for the same thing: abbreviations, older names, vendor names, the words customers use.

## Using the taxonomy when writing a profile

- Put Tier 1 terms in `domains` and Tier 2 terms in `specialties`, spelled exactly as in `./taxonomy.md`.
- If a person's expertise fits an existing term under a different word, use the existing term. Their word may be worth adding as an alias; propose it under Pending suggestions.
- If nothing fits, add a proposed term under `## Pending suggestions` with definition, aliases, date, and whose profile prompted it. Do not put unapproved terms in the profile's `specialties`; describe the expertise in experience tags and the body until the term is approved.
- Never create a new Tier 1 domain on your own. Suggest it to the taxonomy owner.

## Starter domains

Use these if the knowledge base has no `./taxonomy.md` yet. They are a starting point. Most organizations rename, merge, or replace some of them.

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
- Industry Knowledge (placeholder: replace with the sectors, markets, regulators, or customer types the organization works with)

The last one matters more than it looks. The most valuable expertise in most organizations is industry-specific: how a particular regulator thinks, how a customer segment buys, how a material behaves. Each organization should add its own industry domains early.

## Ownership and review

One person or a small group owns the taxonomy. They approve, merge, or reject pending suggestions: monthly while the first 20 to 30 profiles are being built, quarterly after that. When terms are merged, every profile using the old term is updated.

## The trade-off

There is no settled answer on how strict a skills vocabulary should be. A tightly controlled list makes filtering and reporting reliable but misses new or unusual expertise. Free tagging captures more but drifts into synonyms within months. The three tiers are a compromise: controlled at the top, free at the bottom, with aliases bridging the two. Organizations that need formal skills reporting may want a stricter Tier 2, possibly aligned with a published skills framework. Small teams can be looser.
