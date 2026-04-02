#!/usr/bin/env bash
set -e

# Clone skill repositories
git clone https://github.com/anthropics/claude-cookbooks.git ~/claude-cookbooks
git clone https://github.com/tradermonty/claude-trading-skills.git ~/claude-trading-skills

# Link financial modeling skill from cookbooks
mkdir -p ~/.claude/skills
ln -s ~/claude-cookbooks/skills/custom_skills/creating-financial-models ~/.claude/skills/

# Link all trading skills
for skill_dir in ~/claude-trading-skills/skills/*/; do
  ln -s "$skill_dir" ~/.claude/skills/
done

echo "Done. Skills linked to ~/.claude/skills/"
