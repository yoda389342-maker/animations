# Second Life Furniture Animation Catalog

## Goal

Document Second Life furniture animation menus, AVsitter mappings, and LSL integration notes. This is not a CSS, SVG, or canvas animation project.

## Evidence standards

Keep menu labels, observed avatar behavior, and tested script triggers separate. Mark unknown details as unverified rather than guessing. Record furniture name, version, menu path, participant slots, and source where available.

## Start here

- [Catalog standard and lookup workflow](docs/CATALOG.md)
- [Furniture index (JSON)](catalog/index.json)
- [Executive Desk starter profile](catalog/moon-song-executive-desk.json) (9 historical office-action records; partial)
- [Cataclysmic Bed profile](catalog/good-moaning-cataclysmic-bed.json) (awaiting verified source metadata)

The catalog is a shared documentation reference. A separate authorized test client has demonstrated basic avatar control and read-only animation and occupancy monitoring in world. Partial live evidence is documented below; this repository does not deploy a controller, and catalog-driven control has not been established.

## Listener and validation

- [Animation-state listener specification](spec/listener/animation-state-listener.md) — read-only telemetry; occupancy and optional source IDs are separate evidence.
- [Public validation report](docs/animation-state-validation.md) — aggregate results from five sessions, current limitations and remaining live checks.
- [Slot access and participation](spec/slot-access.md) — standalone read-only documentation standard for ordinary multi-seat objects.
- [Controlled child-seat test](docs/controlled-child-seat-test.md) — independent ordinary test fixture and acceptance rules.

## Planned layout

- `catalog/` — reviewed animation metadata and menu mappings
- `scripts/` — original LSL source
- `docs/` — usage notes and verification records

## Public repository boundaries

Include only material authorized for public sharing. Do not commit credentials, private chats, purchased animation assets, or private recordings.
