# Furniture catalog standard (v1.1)

## Intent

A reusable record format for Second Life AI characters. Every actual furniture item has its own identity, menu hierarchy, observed motion, prerequisites, and possible transitions. Do not assume that similar labels on different furniture produce the same result. Do not hard-code a character or assume that a particular native seat is the scene leader.

## Lookup and evidence

1. Resolve the exact furniture name and version. Avoid fuzzy auto-selection when several objects match.
2. Search action tags and plain-language descriptions. A native button label alone is not a description of motion.
3. Bind the requesting participant, performer, partner (if present), and operator to the correct furniture slots at runtime. A scene leader can be either participant.
4. Check actual participant authorization and agreement, occupancy, required props, and supported trigger mode before giving a menu instruction or selecting a pose. These are runtime prerequisites, not instructions to insert recurring out-of-character dialogue into a fictional scene. Actual participants retain the ability to decline, stop, stand, or leave.
5. For a manual action, give the shortest exact navigation path: `Furniture → Menu → Button`. Identify who should operate it and allow them to decline or stop. Do not imply a pose changed before a result is confirmed.
6. Report selected, acknowledged, and visually or technically verified as distinct states. If uncertain, ask for clarification rather than guessing.

## Record format

Each furniture profile has an ID, display name, known version or null, completeness status, and actions. Each action has:
- stable action ID; exact menu path and affected native slot;
- separately recorded menu evidence and motion evidence;
- neutral technical motion description and searchable meaning tags, distinct from fictional dialogue or characterization;
- required participant count, prop requirements and other prerequisites, where verified;
- trigger capability (direct, manual UI, or unknown), plus manual navigation where documented;
- result check and evidence reference, without publishing private recordings;
- documented entry and exit states, compatible follow-up actions, and independently verified transitions (unknown until tested);
- optional example scene beats and branching choices for ordinary interactions; distinguish creative suggestions from proven native behavior;
- uncertainty notes.

Unknown values are null. The index links to each profile and marks incomplete profiles explicitly. Historical observations are not proof that current scripts or a newer furniture version behave identically. Do not mark an entry complete without verifying both motion and operational requirements.

## Animation metadata standard (v1.1)

This extends the existing evidence-first record format. It is a documentation standard, not a tested controller, and it does not retroactively validate historical action records. Use the following fields for new records; migrate old entries only when their source evidence supports the new fields.

### Identity and environment

| Field | Type / meaning |
| --- | --- |
| `id` | Stable identifier, e.g. `FURN-<furniture-id>-<nn>`. Never encode a mutable stage or mood into the identifier. |
| `label` | Exact native menu button or poseball label, if observed; keep a display label or alias separate. |
| `furniture_version` | Exact observed furniture or script version; null if unknown. |
| `menu_path` | Ordered native dialog labels as observed; record the selected label separately from other visible labels. |
| `actors` | Number of occupied or required participant slots, distinguishing observed occupancy from a verified requirement. |
| `roles` | Per-actor native slot, visible anchor (seat, wall, floor, bed, etc.) and role where established. Do not infer a role from avatar appearance or position alone. |
| `facing` | Per-actor observed relative orientation, including its reference actor or furniture surface; use null where obscured. |
| `control_method` | Observed interface type: native menu, poseball, script, or unknown. This is evidence of the interface type, not proof that automation can operate it. |

### Observations and interpretation

| Field | Type / meaning |
| --- | --- |
| `description` | Factual, neutral description of visible placement, movement and furniture or prop usage. Distinguish one-frame observations from motion tracked over time. |
| `duration_seconds` | Measured animation duration only when established; do not substitute total recording length. |
| `tempo` | Static, slow, moderate, fast, erratic, or null; include the observed interval or measurement basis. |
| `loop` | Yes, no, hold-last, or null; confirm through sustained observation rather than assuming a repeating pose. |
| `sightlines` | Camera viewpoint and what was visible or obscured. |
| `coverage` | Factual visibility, occlusion and render observations; distinguish a verified prerequisite from what happened to be visible in a source clip. |
| `sounds` | Authorized audio references or observed ambience, if actually reviewed. An audio track's presence alone does not identify its contents. |
| `stage` | Optional, separately assigned semantic classification; nullable and never part of a stable ID. |
| `intensity` | Optional 1–5 assessment, with the assessment basis; subjective unless supported by a defined measurement. |
| `intent_tags` | Optional mood or verb keywords for retrieval, explicitly labeled as interpretation rather than visual evidence. |
| `transitions` | Separate observed entry/exit events from independently tested compatible transitions and proposed transitions. Null means not established. |

### Evidence and review requirements

- `source`: authorized source reference, filename or non-sensitive recording identifier, and clip-relative timestamps or intervals. Do not publish private media URLs or private recordings.
- `verification_status`: field-level `verified`, `inferred`, or `unknown`. Give the method and basis for each verified claim; include confidence/uncertainty notes where relevant.
- Preserve visible labels, actual selections, observed states, and verified execution results as distinct evidence categories.
- Use null for missing, unreviewed, or unverified fields. Use an explicit false only when evidence establishes that a condition is absent.
- Keep factual evidence separate from semantic assessments. Do not treat a categorization, example, or apparent movement as a tested selection or repeatable transition.
- A clip duration, sampled frame and observed menu cannot by themselves establish an animation length, exact click timestamp, loop, or operational capability.

### Adoption

The semantic fields supplement the factual evidence layer; they do not replace it. Existing profiles retain their current schema version and completeness status until intentionally migrated and validated. New records should link to their source evidence without publishing the source footage. This update defines documentation fields only; it adds no animation assets, action mappings or controller code.

## Scene planning

Before a scene, select the exact item and load its specific profile. A reusable scene plan expresses intent, available actions, conditions, possible next steps and fallback paths. Adapt to the participant's response instead of following a rigid sequence; stop or ask for clarification when a transition, request, or current state is unknown. Keep proposed flows separate from the evidence of actual furniture operation.

## Suggested controller behavior

A general-purpose integration can expose inventory/nearby-furniture discovery, catalog lookup, selection, operator instructions, permission checks, result reporting, and cancellation. Do not assume that the catalog itself supplies animation assets, script access, sitter permissions, or a remote control API. No action is automatically authorized by a menu record. Script execution and native menu control must be tested separately.

## Publishing

Only publish authorized metadata and original code. Keep private conversations, original recordings, access tokens, asset UUIDs that are not meant to be public, and licensed animation files out of this public repo. Never upload a source notecard wholesale without reviewing what may be shared.
