# Animation State Listener — specification

**Status:** implementation candidate; live-grid validation pending.  
**Dependency:** LibreMetaverse 3.1.6, AvatarManager.AvatarAnimation.  
**Scope:** general-purpose, read-only animation telemetry and ordinary furniture diagnostics.

## 1. Purpose and non-goals

Observe simulator animation events to detect avatar state changes without using
screen imagery or chat. Do not trigger animations, click menus, send scripted
object messages, update a catalog, infer an animation name or meaning, or
modify narrative/conversation behavior.

## 2. Evidence boundaries

The event carries observed avatar identity and a list of animation UUIDs,
sequence values, and source-object UUIDs when supplied. These are simulator
observations, not proven furniture attribution or verified semantics.
Keep future interpretations separate from raw observations. A source that is
absent stays unknown unless separately supported by positive evidence; source
presence alone does not establish membership in a particular linkset.

## 3. Observation scope and privacy

Opt-in per diagnostic session, disabled by default. Self only by default;
an explicitly opted-in, preconfigured authorized owner can be included.
Discard unrelated and auto-paired avatars. No name resolution or chat content
is required. Keep raw event logs on the operator's own machine; do not publish
them or private recordings to this repository.

## 4. Baseline phase

Before ordinary furniture testing, establish a per-avatar, per-session AO and
background baseline:

- Disable third-party AO HUDs or document a known fixed configuration. The
  optional diagnostic flag in AI Bot skips its own AO initialization only.
- Record ordinary idle, typing, walking, ground sitting, standing, and gestures.
- Include a 120-second quiet observation interval with no furniture occupied.
- Capture the unique observed UUIDs and separate configured AO candidates.

The implementation writes a timed baseline candidate file with an adjustable
capture window (default 240 s, range 120–3600). A completed time window
does not automatically validate the procedure or establish AO membership.

## 5. Set comparison

Maintain a previous active set per avatar. Initial observation is labeled
initial_snapshot, not a proven animation-start event. For subsequent events,
calculate added and removed UUID sets, metadata changes for common UUIDs, and
unchanged count. Preserve sequence and source on each individual animation,
including source-only or sequence-only changes. Do not use numeric sequence
comparison to determine recency; equality is sufficient and sequence values
can wrap. Do not drop exact duplicate events. Flag repeated UUID entries
within a packet and preserve the duplicate packet observations; retain the
first entry when computing the state instead of guessing which is newest.

## 6. Local log format

One directory per session UUID. The append-only state.log uses TSV with JSON
arrays for nested values:

| Column | Meaning |
| --- | --- |
| ts_wall | UTC ISO 8601 timestamp with millisecond precision |
| ts_mono_ticks | Elapsed monotonic TimeSpan ticks (100 ns); ordering within this listener |
| session_id | Random session UUID |
| avatar_uuid | Observed, explicitly scoped avatar |
| avatar_role | self or other |
| phase | baseline_capture or observation |
| kind | initial_snapshot, set_change, metadata_change, duplicate_event |
| added | JSON array of animation observations |
| removed | JSON array of previous animation observations |
| metadata_changes | JSON array of before/after per-UUID observations |
| unchanged_count | Number of unchanged active entries |
| duplicate_animation_ids | JSON array of duplicate UUIDs within the incoming packet |
| duplicate_packet_entries | JSON array of entries with duplicated IDs |

Each observation includes animationId, sequence, and sourceObjectId, which can
be null. The initial snapshot is required to reconstruct later deltas.
Catalog record IDs, inferred source membership, drift claims and pose names
are not recorded by this diagnostic. baseline.json separately stores the timing
window, observed candidate UUIDs, configured self AO candidates and
operatorProcedureValidated: false until independently accepted.

## 7. Ordinary live-grid validation gates

Run in order, on an owner-controlled test avatar in a region that allows bots:

1. Capture baseline, then verify that self events arrive for ordinary
   movements and that repeated events retain correct per-animation metadata.
2. Test 20 ordinary single-prim chair sit/stand cycles and record discrepancies.
   An ordinary state transition can involve multiple UUIDs; a same-set event
   with changed metadata is not equal to a dropped event.
3. Repeat ordinary seating with a known AO configuration. Look for
   background changes without promoting membership guesses into facts.
4. Test ordinary linked-prim seating. Establish whether the reported source
   is a child, root, other object or absent. Missing sources remain unknown.
5. If separately authorized, enable observation of the preconfigured owner's
   avatar and repeat ordinary movements. Establish whether the client receives
   those events; do not equate no event with unchanged state.

Record arrival coverage, source presence, metadata changes and uncertainties.
A failed or missing observation blocks any claim of reliable detection for
that test case. No operational or semantic mapping is part of this validation.

## 8. Acceptance

Unit tests must cover initial snapshots, addition/removal, sequence wrap,
source metadata, duplicate events, independent avatar state, scope restrictions
and append-only record structure. The implementation's library dependency is
verified by source inspection; compilation and live-grid behavior must be
reported separately. Never claim a live test passed unless its evidence was
actually collected.
