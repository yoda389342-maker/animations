# Controlled ordinary child-seat test

**Status:** proposed fixture, API behavior checked against Second Life Wiki;
the exact published script revision has not been verified in-world. Use disposable new prims, not existing
furniture. The monitor is read-only; this separate fixture sets ordinary
sit targets and reports actual occupancy of each target to its owner.

## 1. Setup once

1. In an owner-controlled place where rezzing and scripts are allowed, rez
   two cubes side by side, sufficiently spaced so seated avatars do not overlap.
2. Select the future child cube first, then shift-select the future root cube
   and link them (Ctrl+L). The last selected prim is the root.
3. Name the linked object `AI Bot Child Seat Test`. In its root contents,
   insert [child-seat-fixture.lsl](../scripts/diagnostics/child-seat-fixture.lsl)
   into a new script. Nobody should be sitting when the script is first saved.
4. Wait for the floating text to show Root: empty and Child: empty.
   The owner-only chat line records the two different prim UUIDs.

Both sit targets are created explicitly. The fixture uses
[llLinkSitTarget](https://wiki.secondlife.com/wiki/LlLinkSitTarget)
and [llAvatarOnLinkSitTarget](https://wiki.secondlife.com/wiki/LlAvatarOnLinkSitTarget).
Use only the independently reported sitter at each target as ground truth.

## 2. Capture

Use the already CI-tested AO/seat monitor launcher (no new build required).
Keep the same outfit, acknowledge the existing baseline before seating,
then perform a single sequence:

- Sit the authorized human avatar on the root cube, verify Root: occupied.
- Have the bot join the ordinary seat. Verify Child: occupied; the owner
  chat must identify the child sitter, not merely two avatars at a root.
- Have the bot stand and then the human stand. Verify both empty.
- If the child was never occupied, sit directly on the child cube with the
  human avatar, then stand, preserving the owner-only fixture messages.

Retain the four matching monitor files and the fixture's corresponding
owner-only chat lines. They contain raw IDs; share privately for analysis
only. Redact identifiers from any published results.

## 3. Decisions

- **Direct-child observation:** independently occupied child has a monitor
  sample with a direct parent matching the child UUID and a resolved root
  matching the fixture root UUID.
- **Root-only observation despite known child:** the monitor supplies a
  resolved root/direct parent equal to root while the fixture confirms
  the avatar at its child target. This is evidence of root-only reporting
  for that case, not a child-resolution pass.
- **Unresolved:** child occupation is confirmed, but the monitor lacks a
  corresponding reliable parent/root sample. Distinguish this from root-only
  reporting and from a cleared parent.
- **Invalid/unexercised:** no independently confirmed child sitter, modified
  linkset, mixed sessions, missing fixture evidence, or conflicting records.
  Do not count this as a pass or failure of child observation.

This tests a known ordinary sit target, not native slot mappings for
third-party products or animation provenance. It makes no operational claim
about any existing furniture. No outfit changes or animation source analysis
are needed for this independent parent-observation test.

Remove or put away the disposable fixture after validation; do not modify
other furniture. No controller or catalog integration is part of this test.

## 4. Observed case (2026-12-29)

Owner-supplied fixture chat confirms an ordinary link-2 child was occupied
by the active authorized other avatar. The root and sitter IDs match the
monitor, which samples only the root; no distinct child parent is sampled.
The viewer clock has minute resolution, so exact packet alignment is not
established. This is a root-only session result with an exercised child,
not a direct-child pass. See [the fifth-session evidence](animation-state-validation.md#supplemental-child-seat-confirmation-same-session).

## Ordinary seated dialog receipt — next acceptance test

Use the existing controlled two-prim fixture with independently established
root and child sit targets. The supplemental diagnostic script emits a
neutral bracketed label corresponding to the target on which the monitored
agent is observed by the fixture, after a short hold. It does not modify sit
targets or trigger animations. The exact object UUID is selected in the
existing read-only dialog launcher; no AO scan or baseline completion is
required. The separate ordinary touch test remains the unseated receipt
control (not necessarily the same sending prim). The fixture's private
sitter ID and raw chat are not published.

Acceptance is evaluated once from the matching session artifacts:

- The dialog is self-addressed; its selected sender and root relationship
  match the known fixture. The text has one unambiguous bracketed label
  matching a declared fixture seat, with the fixture independently reporting
  the monitored agent at that target.
- At least one sampled nonzero parent observation precedes and one follows
  the dialog receipt, for the same avatar, session and simulator, with the
  same resolved fixture root. No observed clearance, changed root, or loss
  of tracking intervenes. Compare elapsed monotonic ticks, not viewer chat
  minutes. This is a sampled association, not proof of uninterrupted
  occupancy between samples or that the script caused an animation.
- Archive the matching dialog, animation, seat and baseline files and
  supplemental fixture ground truth privately. Publish aggregate results.

A receipt outside the bracketing parent interval, an absent/ambiguous label,
a label not declared by the fixture, missing fixture ground truth, or
unresolved/contradictory parent data is **inconclusive**, not a pass and not
grounds for automatic retries. A root-only parent result is sufficient for
the object association; resolving a distinct child is not required.

A script-reported label is always furniture-asserted, never simulator-
verified. Fixture ground truth may support participation in this specific
ordinary occupancy test; it cannot justify assigning participation for other
actions or undocumented slots. No executable menu mapping, automated
dialog reply, or catalog changes are part of this diagnostic.

### Result of the ordinary seated-dialog test (2026-12-29)

Passed the controlled fixture acceptance: one expected self-directed dialog
was bracketed by samples of the same resolved nonzero root, 25.4286 ms
before and 974.3642 ms after receipt. The owner-only fixture separately
reported the monitored avatar at the child target. Direct parent remained
root in all 61 nonzero samples. See the [aggregate validation report](../docs/animation-state-validation.md#live-ordinary-seated-dialog-acceptance--2026-12-29).
The finding is sampled and fixture-specific; labels remain furniture-asserted.
