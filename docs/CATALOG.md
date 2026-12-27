# Furniture catalog standard (v1)

## Intent

A reusable lookup layer for Second Life AI characters and their furniture. One catalog serves many furniture items, avatars, and scene roles; do not hard-code a character or assume that a particular native seat is the scene leader.

## Lookup and evidence

1. Resolve the exact furniture name and version. Avoid fuzzy auto-selection when several objects match.
2. Search action tags and plain-language descriptions. A native button label alone is not a description of motion.
3. Bind the requesting participant, performer, partner (if present), and operator to the correct furniture slots at runtime. A scene leader can be either participant.
4. Check explicit participant agreement, occupancy, required props, and supported trigger mode before giving a menu instruction or selecting a pose.
5. For a manual action, give the shortest exact navigation path: `Furniture → Menu → Button`. Identify who should operate it and allow them to decline or stop. Do not imply a pose changed before a result is confirmed.
6. Report selected, acknowledged, and visually or technically verified as distinct states. If uncertain, ask for clarification rather than guessing.

## Record format

Each furniture profile has an ID, display name, known version or null, completeness status, and actions. Each action has:
- stable action ID; exact menu path and affected native slot;
- separately recorded menu evidence and motion evidence;
- neutral visible-motion description and searchable meaning tags;
- required participant count, prop requirements and other prerequisites, where verified;
- trigger capability (direct, manual UI, or unknown), plus manual navigation where documented;
- result check and evidence reference, without publishing private recordings;
- uncertainty notes.

Unknown values are null. The index links to each profile and marks incomplete profiles explicitly. Historical observations are not proof that current scripts or a newer furniture version behave identically. Do not mark an entry complete without verifying both motion and operational requirements.

## Suggested controller behavior

A general-purpose integration can expose inventory/nearby-furniture discovery, catalog lookup, selection, operator instructions, permission checks, result reporting, and cancellation. Do not assume that the catalog itself supplies animation assets, script access, sitter permissions, or a remote control API. No action is automatically authorized by a menu record. Script execution and native menu control must be tested separately.

## Publishing

Only publish authorized metadata and original code. Keep private conversations, original recordings, access tokens, asset UUIDs that are not meant to be public, and licensed animation files out of this public repo. Never upload a source notecard wholesale without reviewing what may be shared.
