#!/usr/bin/env bash
# contracts.sh — pinned-string CONTRACTS shared between odeshi-helper and tests.
#
# Each constant below is a CONTRACT: it appears in user-visible output AND is
# pattern-matched by the test harness, the structural validator, and the
# /odeshi:health-check skill. Edits MUST be coordinated:
#
#   1. Update the constant here.
#   2. Run scripts/validate-plugin.sh (drift canary C4 greps bin/odeshi-helper
#      for the literal — fails loudly if the helper has not been updated).
#   3. Run scripts/tests/odeshi-helper-hook-test.sh + plugin-validate-test.sh.
#
# This file is sourced (not executed). It must remain side-effect-free at
# the top level: declare constants only.
#
# Origin: BL-025-k synthesis 2026-05-11 (F5 — centralize pinned-string
# contract; both odeshi-helper AND tests source this; structural check C4
# greps bin/odeshi-helper for the literal as a drift canary).

# ────────────────────────────────────────────────────────────────────
# ODESH_STDERR_CONDUCTOR_MISSING
# ────────────────────────────────────────────────────────────────────
# Stable stderr advisory emitted by `odeshi-helper conductor-inject` when
# CONDUCTOR.md is absent or unreadable. Health-check tooling and the
# odeshi-helper-hook-test harness pattern-match on this literal — DO NOT
# edit casually. The em-dash is intentional (matches the live string).
readonly ODESH_STDERR_CONDUCTOR_MISSING="OpenDeshi: CONDUCTOR.md missing — manager protocol will not be injected this session"
