# Slot access and participation — documentation specification

**Version:** 0.1.0. **Status:** standalone draft for review.
**Scope:** ordinary single- and multi-seat Second Life furniture, read-only documentation.
Does not alter the existing catalog schema or implement a controller.
Not a statement of runtime permissions or verified slot identity.

## 1. Independent facts

A multi-seat object may have any number of native slots. Preserve the native
slot identifier from authorized source material and any displayed label;
do not assume two slots, assign an avatar's identity to a slot, or derive a
slot from a root object. Use an explicit unknown when the identifier is missing.

For each documented ordinary action and native slot, distinguish:

| Field | Allowed values / meaning |
| --- | --- |
| native_slot | Exact native identifier, or null if unknown |
| documentation_status | complete, partial, unassessed |
| participation | participating, not_participating, unknown |
| menus_observed | List of menu paths actually observed from that slot under recorded conditions; null if unassessed |
| menu_assessment | complete, partial, unassessed; completeness applies only to the assessed conditions |
| evidence | References to authorized non-private documentation or observation; null when unavailable |

Documentation completeness is not participation. A fully observed
nonparticipating slot may have complete documentation and menu observations.
An unassessed slot cannot be classified as nonparticipating just because its
record is empty. A slot's participation in one action does not determine
whether a menu is accessible from that slot.

## 2. Menu observation

Record menu labels as observed, not inferred. A list is evidence restricted
to the tested conditions, not a permission grant or a menu execution
instruction. Configuration, current occupancy and other object settings may
change the displayed set.

- Null means no assessment.
- An empty list means assessed and no applicable menus were observed in the
  stated conditions. It does not prove impossibility under all conditions.
- An unobserved path is not automatically inaccessible.
- Menu visibility does not prove that an ordinary action executes, that a
  specific slot participates, or that an animation started.

When observations disagree, retain both with their conditions and mark the
conflict unresolved.

## 3. Listener limits

A cached parent/root sample provides sampled object occupancy, not native
slot identity, animation provenance, physical posture or menu availability.
Even a differing linked child does not by itself establish a catalog slot.
A missing sample is unknown rather than an exit. A removed animation UUID
does not establish natural completion; playback could have been interrupted.
A sequence value is compared for equality, not chronological ordering.

See [listener specification](listener/animation-state-listener.md) and
[ordinary live evidence](../docs/animation-state-validation.md).
A separately established slot identity must not be represented as proven by
the listener alone.

## 4. Illustrative example (synthetic, ordinary bench)

The following is an illustration of independent fields; none of it is
claimed as live-tested furniture or an executable mapping.

```yaml
example: true
object_type: ordinary_bench
slots:
  - native_slot: left
    documentation_status: complete
    participation: participating
    menus_observed: [[Seat]]
    menu_assessment: partial
  - native_slot: middle
    documentation_status: complete
    participation: not_participating
    menus_observed: [[Seat]]
    menu_assessment: partial
  - native_slot: right
    documentation_status: unassessed
    participation: unknown
    menus_observed: null
    menu_assessment: unassessed
```

This example does not establish a behavior or actual menu for any real object.

## 5. Publication and acceptance

Keep raw avatar, object and animation identifiers, logs and private source
material out of public records unless individually cleared for publication.
No actual furniture or asset references are supplied by this specification.
Before accepting a factual ordinary seat record, check that source and
conditions are recorded, slot status and participation are separate, and
uncertainty is preserved. This standalone draft neither changes live bot
behavior nor claims an implemented or validated catalog integration.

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

### Result of the ordinary seated-dialog test (2026-12-29)

Passed the controlled fixture acceptance: one expected self-directed dialog
was bracketed by samples of the same resolved nonzero root, 25.4286 ms
before and 974.3642 ms after receipt. The owner-only fixture separately
reported the monitored avatar at the child target. Direct parent remained
root in all 61 nonzero samples. See the [aggregate validation report](../docs/animation-state-validation.md#live-ordinary-seated-dialog-acceptance--2026-12-29).
The finding is sampled and fixture-specific; labels remain furniture-asserted.
