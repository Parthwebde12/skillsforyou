# AGENTS.md

Instructions for AI coding agents working in this repository.

## Repository Layout

- `skills/<skill-name>/SKILL.md` — Individual, standalone agent skills.
- `skills/_template/SKILL.md` — Starting template for new skills (do not include it in the `README.md` table or badge count).
- `scripts/install.sh` / `scripts/install.ps1` — Install scripts for copying skills into agent config directories.
- `.github/` — Issue/PR templates and CI validation.

## Adding or Editing a Skill

1. Keep each skill focused on **one** clear habit or problem, and keep `SKILL.md` concise so it stays cheap on context.
2. Required YAML frontmatter in every `skills/<skill-name>/SKILL.md`:
   ```yaml
   ---
   name: skill-name
   description: One short sentence explaining what this skill does and when an agent should use it.
   ---
   ```
   The `name` must match the folder name (lowercase, hyphen-separated).
3. When adding or removing a skill, also update the table and the `skills-<N>` badge in `README.md`.
4. Do not modify unrelated skills or docs unless asked.

## Validation

Every pull request runs `.github/workflows/validate.yml`, which checks:

- All `skills/*/SKILL.md` files (excluding `_template`) have valid `name` and `description` frontmatter.
- Folder names match `name`.
- Each skill is listed in `README.md`.
