#!/usr/bin/env bash
set -e

echo "Initializing Celestia_Dev_Design repository..."

# -----------------------------
# Helper
# -----------------------------
mk() { mkdir -p "$1"; }

# -----------------------------
# Core Folders
# -----------------------------
mk docs design game ai tools tests assets builds scripts .github/workflows

# -----------------------------
# Docs
# -----------------------------
cat > docs/vision.md <<'EOF'
# Celestia – Vision

## Core Idea
Celestia is a systems-driven game designed around emergent gameplay, strong thematic identity, and scalable mechanics.

## Pillars
- Mechanical depth without unnecessary complexity
- Systems that interact meaningfully
- Content driven by rules, not scripts
- AI-assisted iteration as a first-class workflow

## Target Outcome
A playable, extensible game foundation capable of supporting long-term expansion.
EOF

cat > docs/gameplay.md <<'EOF'
# Gameplay Overview

## Core Loop
1. Explore
2. Engage with systems (combat, dialogue, economy)
3. Make strategic decisions
4. Receive consequences
5. Progress and unlock depth

## Player Agency
Players influence outcomes through preparation, positioning, timing, and long-term planning.
EOF

cat > docs/world_lore.md <<'EOF'
# World & Lore

## Setting
To be defined. This file will evolve alongside mechanics to ensure narrative-mechanical cohesion.

## Rule
Lore must support gameplay systems, not constrain them.
EOF

cat > docs/technical_overview.md <<'EOF'
# Technical Overview

## Architecture Goals
- Modular
- Engine-agnostic core concepts
- Data-driven systems

## Constraints
- No hard coupling between systems
- Deterministic logic where possible
EOF

cat > docs/roadmap.md <<'EOF'
# Development Roadmap

## Phase 1 – Foundation
- Core loop
- Core systems
- Minimal content

## Phase 2 – Expansion
- Additional mechanics
- Content scaling
- Balancing

## Phase 3 – Polish
- Performance
- UX
- Final content pass
EOF

cat > docs/ai_guidelines.md <<'EOF'
# AI Usage Guidelines

## Role of AI
AI assists with:
- Code generation
- Design iteration
- Documentation
- Testing strategies

## Rules
- Follow existing structure
- Do not invent systems without design reference
- Prefer clarity over cleverness
- Respect decisions_log.md
EOF

cat > docs/decisions_log.md <<'EOF'
# Decisions Log

All irreversible or architectural decisions must be logged here.

Format:
- Date
- Decision
- Rationale
- Alternatives considered
EOF

# -----------------------------
# Design
# -----------------------------
mk design/mechanics design/systems design/levels design/ui_ux design/balancing

cat > design/mechanics/combat.md <<'EOF'
# Combat Mechanics

## Goals
- Tactical depth
- Readable outcomes
- Skill expression

Details to be defined.
EOF

cat > design/mechanics/movement.md <<'EOF'
# Movement Mechanics

Defines how entities traverse space and interact with terrain.
EOF

cat > design/mechanics/progression.md <<'EOF'
# Progression

Player growth through systems, not stat inflation.
EOF

cat > design/systems/ai_behavior.md <<'EOF'
# AI Behavior System

AI entities operate via state machines or utility-based decision making.
EOF

cat > design/levels/templates.md <<'EOF'
# Level Templates

Reusable level design patterns.
EOF

cat > design/ui_ux/flows.md <<'EOF'
# UI / UX Flows

User journeys and interface logic.
EOF

cat > design/balancing/formulas.md <<'EOF'
# Balancing Formulas

All numeric tuning logic belongs here.
EOF

# -----------------------------
# Game (engine-agnostic)
# -----------------------------
mk game/core/game_loop game/core/state_management game/core/event_system
mk game/entities/player game/entities/enemies game/entities/npcs
mk game/systems/combat game/systems/inventory game/systems/quests game/systems/dialogue
mk game/ui game/input game/config

# -----------------------------
# AI
# -----------------------------
mk ai/prompts ai/agents ai/rules ai/memory

cat > ai/prompts/code_generation.md <<'EOF'
# Code Generation Prompt

Generate code that:
- Is modular
- Is readable
- Matches repository conventions
- Avoids premature optimization
EOF

cat > ai/prompts/level_design.md <<'EOF'
# Level Design Prompt

Design levels using existing mechanics and constraints only.
EOF

cat > ai/agents/programmer_agent.md <<'EOF'
# Programmer Agent

Responsible for implementation fidelity and technical correctness.
EOF

cat > ai/rules/project_constraints.md <<'EOF'
# Project Constraints

- No monolithic systems
- No magic numbers
- Explicit dependencies only
EOF

cat > ai/memory/summaries.md <<'EOF'
# AI Memory Summaries

High-level summaries used to maintain long-term coherence.
EOF

# -----------------------------
# Assets
# -----------------------------
mk assets/art/characters assets/art/environments assets/art/ui
mk assets/audio/music assets/audio/sfx assets/shaders assets/animations

# -----------------------------
# Tests
# -----------------------------
mk tests/unit tests/integration tests/gameplay tests/performance

# -----------------------------
# Tools / Scripts / Builds
# -----------------------------
mk tools/editors tools/exporters tools/importers tools/automation
mk builds/windows builds/linux builds/mac builds/consoles

cat > scripts/setup_environment.sh <<'EOF'
#!/usr/bin/env bash
echo "Environment setup placeholder."
EOF

chmod +x scripts/setup_environment.sh

# -----------------------------
# GitHub Meta
# -----------------------------
cat > .github/workflows/ci.yml <<'EOF'
name: CI

on: [push, pull_request]

jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Validate repository structure
        run: echo "CI placeholder"
EOF

# -----------------------------
# Root Files
# -----------------------------
cat > README.md <<'EOF'
# Celestia_Dev_Design

AI-first game development repository.

## Purpose
Provide a clean, scalable foundation for building Celestia with AI assistance.

## Structure
- docs/: vision and documentation
- design/: game design source of truth
- game/: implementation
- ai/: AI prompts, rules, agents
EOF

cat > CONTRIBUTING.md <<'EOF'
# Contributing

- Follow existing structure
- Update documentation with changes
- Log major decisions
EOF

cat > CHANGELOG.md <<'EOF'
# Changelog

All notable changes will be documented here.
EOF

cat > LICENSE <<'EOF'
MIT License
EOF

cat > .gitignore <<'EOF'
# Builds
builds/

# OS
.DS_Store

# IDE
.vscode/
.idea/
EOF

echo "Celestia_Dev_Design repository initialized successfully."
