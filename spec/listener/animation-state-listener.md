# Animation State Listener — specification

**Status:** read-only listener implemented in a separate test client; partial
ordinary live-grid acceptance. See the [public validation report](../../docs/animation-state-validation.md).
**Dependency:** LibreMetaverse 3.1.6, AvatarManager.AvatarAnimation.
**Scope:** general-purpose, opt-in animation telemetry and ordinary seating diagnostics.

## 1. Purpose and non-goals

Observe simulator animation events and cached object-parent state independently
without using imagery or chat. Do not trigger animations, click menus, send
object messages, update catalogs, infer animation names or meaning, or modify
conversation behavior. This is not an executable controller.

## 2. Evidence model

Keep these distinct:

- Raw animation observations: avatar, active animation UUIDs, sequence and
  optional source UUID. Preserve null and duplicates.
- Cached occupancy observations: simulator scope, direct parent, resolved
  root, resolution status and time of sample.
- Interpretation: not part of the read-only listener; no inferred cause or
  semantic value is written into verified observations.

A source UUID is opportunistic evidence, not mandatory and not necessarily
the seat parent. Existing live evidence demonstrates missing and differing
source fields. A nonzero resolved parent supports sampled occupancy;
it does not prove that a particular animation came from that object.
AO, gestures and unrelated animations may coexist. Do not use exclusion
from an incomplete AO list to infer causation.

## 3. Scope and privacy

Disabled by default. Self only by default; a separately opted-in authorized
avatar may be included. Discard unrelated avatars. Keep raw event logs
on the operator's machine; never publish raw identifiers, private chat,
credentials or recordings.

## 4. Baseline

Per avatar and session:

1. Record whether third-party AO is disabled, enabled with a known
   configuration, or unknown. An application AO bypass does not disable
   unrelated AO systems.
2. Where an independently known AO configuration is available, enumerate
   the entire configured animation set rather than extrapolating from
   a short observation window. Distinguish configured membership from
   observed candidate UUIDs; unresolved entries and unavailable sources
   are gaps, not verified nonmembers.
3. Capture ordinary idle, typing, walking, ground sitting, standing and
   gestures. Include a quiet interval of at least 120 seconds without
   object occupancy.
4. Complete the timed candidate baseline before ordinary seating tests.
   Default capture minimum is 240 seconds (configurable 120–3600);
   operator acknowledgement can be required. A timer or acknowledgement
   is not AO membership validation. Preserve potential contamination
   when a nonzero parent is sampled before the boundary.

If source enumeration is unavailable, report the candidate as incomplete;
do not assume observed IDs exhaust the AO.

## 5. Animation events

Maintain an independent active set per avatar. Initial observation is
`initial_snapshot`, not a proven start. Compare sets for additions/removals
and per-UUID metadata changes, including sequence-only and source-only changes.
Do not compare sequence values numerically to decide recency; equality
is sufficient and sequence can wrap. Keep exact duplicate events and packet
duplicates; retain first entry when computing a repeated UUID's active state.

## 6. Local logs

Append-only TSV with JSON nested values; one directory per session. No
semantic labels or catalog assignments in the raw logs.

### state.log

| Column | Meaning |
| --- | --- |
| ts_wall | ISO 8601 wall timestamp |
| ts_mono_ticks | Elapsed monotonic 100 ns ticks; ordering inside listener |
| session_id | Random session UUID |
| avatar_uuid | Explicitly scoped observed avatar |
| avatar_role | self or other |
| phase | baseline_capture or observation |
| kind | initial_snapshot, set_change, metadata_change, duplicate_event |
| added / removed | Arrays of per-animation observations |
| metadata_changes | Before/after observations for common UUIDs |
| unchanged_count | Number of unchanged active entries |
| duplicate_animation_ids | Duplicate UUIDs within incoming packet |
| duplicate_packet_entries | Duplicated entries as received |
| event_index | Contiguous index for indexed monitor format |

Each observation includes animationId, sequence and optional sourceObjectId.
Initial snapshots enable subsequent replay.

### seat-state.log (indexed format)

| Column | Meaning |
| --- | --- |
| ts_wall / ts_mono_ticks / session_id | Local time and session correlation |
| avatar_uuid / avatar_role / phase | Scoped avatar and phase |
| trigger | animation_sample or periodic_sample |
| kind | initial_snapshot, seat_change, unchanged_sample |
| animation_event_index | Exact matching event index or dash for independent periodic observations |
| seat_observation | JSON object containing independent cached parent/root evidence |

Seat observation stores simulator scope, parent source, parent and root local
IDs, optional object UUIDs and resolution status. Local IDs are simulator
scoped. Distinguish known zero parent, unknown tracking, unresolved
object/root and resolved root. Preserve both direct parent and root;
do not treat a root as a distinct child slot.

Periodic samples are independent of animation receipt. A disappearance
from tracking is unknown rather than a cleared parent. Shared-root
last-sample overlap is not simultaneous measurement; expose sample skew and
leave end/duration null when no terminating sample exists.

### baseline.json

Records candidate window, completion boundary, observed candidate UUIDs,
configured AO candidates, sampled baseline object-parent contamination and
whether the procedure has independently been validated. Never promote a
candidate to verified membership by timing alone.

## 7. Validation priorities (ordinary seating)

1. Establish known AO configuration and candidate coverage where possible;
   preserve unavailable or unresolved membership.
2. Exercise an ordinary seat configured on a child prim; explicitly check
   that observed direct parent and resolved root differ. A direct-root
   sample does not satisfy this test.
3. Exercise ordinary multi-seat object occupancy and clarify the distinction
   between common root, direct parent and independent slot identity.
4. Perform ordinary repeated chair sit/stand cycles, including mixed AO
   activity and gestures. Establish background activity without treating
   every event during occupancy as furniture-caused.
5. Validate both self and explicitly authorized-other observations separately.
   Do not assume absent packets mean unchanged state.

Report exact join counts separately from event kind and sampled presence.
State-set receipt, occupancy observation and provenance are independent
claims; a pass of one is not a pass of the other.

## 8. Acceptance

Automated checks cover set deltas, metadata, duplicate entries, sequence
wrap, scope, matching event indices, monotonic time, baseline boundaries,
parent/root resolution, unknowns and independent sample triggers.
Validation reports must expose per-phase event counts, null sources,
partial or open parent intervals, and limitations. Real-grid coverage is
separate from unit-test coverage. No operational or semantic mapping is
part of this diagnostic.

## Optional script-dialog observation (ordinary receipt tested)

The Second Life `ScriptDialog` packet exposes an object identifier, object
name, message, channel and ordered button labels. The pinned client library
exposes message and object name separately rather than a dedicated title.
See [the packet definition](https://wiki.secondlife.com/wiki/ScriptDialog)
and [targeted llDialog documentation](https://create.secondlife.com/script/lsl-reference/functions/lldialog/).
A displayed label is script text, not simulator-certified slot identity.

The proposed read-only diagnostic accepts dialogs addressed to the observing
client from one explicitly selected ordinary test object; disabled by
default. The local `dialog-state.log` uses the same session and monotonic
clock as animation and seat logs, with an independent receipt index and
JSON payload. The message and ordered button labels are preserved verbatim
locally; the public record contains aggregate evidence only. Never reply,
send commands, infer menu participation or treat a dialog as evidence that
another avatar received it. An absent or stale menu observation does not
establish current identity. Equal ticks or nearby times do not establish
causation. No RLV observation is part of this candidate.

The fifth-session ordinary child fixture was exercised, but only root
parents were sampled. Further repeated root-only cycles are not prioritized.
A neutral dialog receipt test is independent of AO inventory completeness.
One ordinary in-world case confirmed expected self-directed receipt and
absence of the separately addressed human-control message in the self log.
See [live validation](../../docs/animation-state-validation.md#live-selected-object-dialog-receipt--2026-12-29).
The matching companion logs also establish cross-stream time alignment;
all sampled parent values were zero in the touch test. A subsequent ordinary
seated test passed exact dialog receipt between two occupied samples of the
same root; the fixture independently reported a child sitter. The label
remains furniture-asserted. No third-party slot identity or continuous
state is established. See [seated test evidence](../../docs/animation-state-validation.md#live-ordinary-seated-dialog-acceptance--2026-12-29).

### Dialog-label provenance and freshness

A menu label extracted from a script dialog is **furniture-asserted**. The
simulator delivered the text, not a native slot identifier. Keep the
sender object, raw observed text, self recipient, session, and monotonic
receipt timestamp as separate provenance evidence in private observations.
An independently sampled occupied object can corroborate association with
that object, not upgrade its script's slot claim to simulator-verified.
The label is sampled, never assumed to persist: an exit, object or region
change, tracking loss, or stale observation leaves current identity unknown.
Where a documented menu format explicitly identifies slot labels, preserve
exact display text; absent or ambiguous labels mean no slot claim. Do not
infer participation from a label or menu visibility alone. This is a
provenance clarification, not a change to catalog schemas or a control map.
