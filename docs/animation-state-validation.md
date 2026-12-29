# Animation-state telemetry — public validation report

**Status:** partial real-grid acceptance, 2026-12-29. Ordinary seating diagnostics only.
This report contains aggregate, redacted observations; it contains no raw logs,
avatar or object identifiers, private timestamps, account details or implementation
repository references.

## What was tested

Three supplied sessions were replayed independently. The first established
self and authorized-other animation event receipt; later sessions also recorded
cached object-parent observations and resolved roots. The third included
a candidate baseline and an ordinary shared-seat test.

| Evidence | First session | Second session | Third session |
| --- | ---: | ---: | ---: |
| Animation log rows | 759 | 431 | 440 |
| Seat observation rows | Not collected | 435 | 444 |
| Exact animation-to-seat record joins | Not applicable | 431 | 440 |
| Integrity errors | 0 | 0 | 0 |

An exact join validates matching records, not animation source or meaning.
Incomplete observations in earlier sessions remain incomplete.

## Third session

- Total elapsed time: 333.860 seconds (5 minutes 34 seconds).
- Explicit candidate baseline acknowledgement: 276.898 seconds (minimum 240);
  no object parent was sampled before that boundary. This is not a validated AO set.
- 440 animation rows: 2 initial snapshots, 107 set changes, 329 metadata-only
  changes and 2 duplicate-event rows. Overall rate: approximately 79 rows/minute.
- All 440 animation rows had a corresponding seat observation. Four additional
  periodic observations were recorded independently.

| Phase / sampled presence | Rows |
| --- | ---: |
| Baseline, no object parent | 344 |
| Observation, no object parent | 61 |
| Observation, nonzero object parent | 35 |
| Unknown parent on joined records | 0 |

The 35 parent-present rows comprise 17 set changes and 18 metadata-only changes.
The post-baseline period had approximately 101 rows/minute (96 in 56.962 seconds).
**None of these counts establishes that a particular animation was caused by
the occupied object.** An AO or gesture can change while an avatar is seated.

## Occupancy and source observations

Both self and one authorized other avatar had a complete sampled parent-entry
and parent-clearance episode; both resolved to one common root object. The
last-sample overlap estimate was 18.376 seconds, with 5.970 seconds of skew
between the most recent samples at the start. This is not simultaneous
measurement, proof of continuous occupancy, or identification of individual
seat slots. A second configured avatar was untracked and is not counted as
standing or as an observed exit.

The source-object field was absent on every recorded animation entry for
the active other avatar (43 added, 34 removed, 21 metadata-before and
21 metadata-after). Self had populated source values on 34 of 42 additions
and 24 of 31 removals. Even while a parent was sampled, populated self source
values did not always equal that parent: of eight added animation entries,
one matched the parent, six differed and one was null.

**Conclusion:** retain source as optional raw evidence, not a required
signal. Use observed parent/root as evidence of sampled occupancy, not
as proof of animation provenance. Unknown animation membership stays unknown.

## Acceptance status

| Check | Status |
| --- | --- |
| Self and authorized-other animation receipt | Passed for observed sessions |
| Exact joins and replay consistency | Passed for supplied indexed logs |
| Both avatars' ordinary seat entry and clearance | Passed for the third observed case |
| Shared resolved root | Passed for the third sampled case |
| Required source-object field | Not reliable; missing for other avatar |
| Exhaustive AO inventory / verified membership | Not established |
| Real-grid linked child distinct from root | Not observed |
| Individual seat-slot identity | Not established |
| Formal repeated-cycle protocol | Incomplete |

Every resolved seat sample in the third session had direct parent equal to root;
zero samples demonstrated a distinct linked child. A targeted ordinary seating
test must exercise a child seat rather than simply repeat a direct-root case.
There is no verified animation semantic mapping or catalog-driven control
claim in this report.

For the evidence model, see [listener specification](../spec/listener/animation-state-listener.md).

## Fourth live diagnostic — AO-enabled session (2026-12-29)

The four supplied local artifacts (`state.log`, `seat-state.log`, `baseline.json`,
`ao-inventory.json`) share the same session identity. Independent validator
replay returned consistent integrity. Raw identifiers, private inventory labels,
and raw logs are not published.

| Observation | Result |
| --- | ---: |
| Session duration | 319.559 s |
| Explicit baseline completion | 279.486 s |
| Animation rows | 391 |
| Seat samples | 395 |
| Exact animation-to-seat joins | 391 |
| Independent periodic samples | 4 |
| Baseline animation rows (no object parent) | 329 |
| Post-baseline rows with no object parent | 35 |
| Post-baseline rows with a nonzero object parent | 27 |
| Set changes among parent-present rows | 15 |
| Metadata-only changes among parent-present rows | 12 |

No nonzero parent was sampled during the baseline. Both tracked avatars
had one complete parent entry and clearance episode, ending with zero
parent. The same root was sampled for both, with a last-sample overlap
estimate of 13.688495 s and initial sample skew of 3.885272 s. All 28
resolved-parent samples (19 self, 9 authorized other) had direct parent
equal to root; zero distinct child/root samples. This is a successful
ordinary shared-root test, not a test of a seat explicitly on a child prim.
No native slot is established. The other configured avatar remained
untracked. Source fields were again absent for every observed active-other
addition/removal and metadata entry.

### AO scanner

| Inventory and runtime evidence | Result |
| --- | ---: |
| AO loader mode | loaded |
| Available set folders | 4 |
| Candidate set state folders | 25 |
| Entries encountered / resolved | 53 / 53 |
| Distinct resolved animation asset IDs | 52 |
| Entries in loader-supported state folders | 25 |
| Entries in other state folders | 28 |
| Successful returned remote folder reads | 29 / 29 |
| Projected / actually loaded selections | 8 / 8 |
| Actual versus projected state-to-asset map | exact match |

The attempted set label matches the candidate set's base label. Every
actual selection references an asset in the enumerated candidate set.
The baseline file's configured self AO candidate IDs equal the eight
distinct actual loaded IDs. The scan finished without warnings or failure;
inventory completeness was still explicitly unverified. Compared with
the earlier static inventory snapshot (54 links, 26 supported-state
entries), this live read has one fewer Running entry; the reason for
the difference is unknown. Do not infer deletion, missing permission,
or scan completeness from the difference. The scanner does not enumerate
the contents of the other three listed sets. No operator outfit label was
recorded.

Only one of 14 distinct observed self baseline IDs belongs to the
eight actually loaded selections (also one of 14 in the 52 enumerated
assets). During observation with a nonzero parent, two of nine self
added animation entries matched a loaded selection. These facts confirm
that configuration membership alone cannot characterize all active
animations and that configured AO membership can be observed alongside
object occupancy; neither establishes animation causation. The other
avatar's AO is not enumerated. The candidate baseline procedure itself
is still not marked independently validated.

### Acceptance decision

Pass for the observed scanner case: authorized inventory resolution,
eight actual/projection matches, correct session association, AO-enabled
read-only monitoring, and exact replay joins. Prior occupancy-only
claims remain bounded to sampled evidence. Genuine linked-child seat
parent versus root and independent native slot identity remain open.
Do not repeat an arbitrary shared-root test to claim linked-child
acceptance; the next targeted ordinary test must use a seat whose direct
parent is independently known to be a child prim.

## Fifth live diagnostic — repeat AO audit and ordinary seating (2026-12-29)

The four supplied telemetry artifacts share one session identity. Independent
offline replay found consistent integrity. This report publishes aggregate
counts only, not logs or identifiers.

| Observation | Result |
| --- | ---: |
| Session duration | 655.642 s |
| Operator baseline completion | 320.489 s |
| Animation rows | 797 |
| Seat samples | 799 |
| Exact animation-to-seat joins | 797 |
| Independent periodic samples | 2 |
| Pre-completion animation rows | 385 |
| Post-completion rows without object parent | 406 |
| Post-completion rows with nonzero object parent | 6 |
| Distinct child/root samples | 0 |

No object parent was sampled during the candidate baseline. The active
authorized other avatar had three complete observed parent-entry/clearance
episodes on the same resolved root; the durations between the observed
entry and clearance samples were approximately 9.180, 42.029 and 10.182 s.
All six nonzero parent samples had direct parent equal to root. Self had
zero object-parent samples throughout, and no shared occupancy interval was
observed. A second configured avatar remained untracked. Parent evidence
does not establish animation provenance. The exact joins establish row
association, not causal attribution.

The AO-enabled inventory scan again resolved 53/53 entries representing
52 distinct assets; 29/29 returned folder reads succeeded, with no recorded
scan warnings or failures. The eight projected selections again matched
the eight actually loaded selections. Both the item-to-asset mapping and
the actual state-to-asset selection map matched the previous live scan.
The eight configured candidate IDs matched the active selections; only
one of 14 observed self baseline IDs matched those selections. Baseline
procedure validation and inventory completeness are not established. No
outfit label was recorded.

**Decision:** repeat scanner consistency and the three observed ordinary
seat cycles are supported. Supplemental owner evidence below resolves the
previous missing-fixture-evidence gap; direct-child observation remains
unestablished.

### Supplemental child-seat confirmation (same session)

The owner supplied a viewer chat excerpt identifying a ready child seat (link
number 2, with distinct root and child UUIDs), followed by a child-occupied
message naming the active authorized other avatar and child-empty messages.
The fixture root UUID exactly matches all six nonzero parent samples for
that avatar. The supplied child UUID does not occur as a sampled parent.
The occupied and first empty messages are both timestamped in the 08:05
minute of the viewer clock. When converted to the same local time, the
monitor has two entries into that root during that minute (at approximately
:39 and :56); both use the root itself as direct parent. The first ends at
approximately :48. All three entries across the session have root-only
samples and observed clearances.

**Updated decision:** the owner-reported fixture evidence establishes that
a child sit target was exercised, and the corresponding session shows
root-only reporting for that avatar and object. The direct-child
observation criterion was not met. The supplied chat has minute resolution,
so it cannot prove exact temporal overlap with a specific monitor row or
uniquely identify the episode. This is a bounded root-only finding, not
proof that the simulator universally reports roots, nor proof of third-party
slot identity. The self avatar did not sit in this session. The fixture
script revision is not independently established by the chat excerpt.

Preserve the sampled root as occupancy evidence; do not assign a child
or slot from it. No repeat AO inventory audit or baseline is needed to
interpret this session. Raw avatar/object identifiers and viewer chat are
kept private.

## Next independent diagnostic

Prioritize an ordinary self-addressed script-dialog receipt test rather than
repeating root-only seating tests. The protocol and exact pinned client API
expose message/object-name text, sender object ID, channel and button labels;
there is no dedicated native-slot field. A dialog-observation candidate
passed offline implementation checks (91 .NET and 25 Python tests,
including two focused dialog-capture tests). It is read-only, scoped to a selected test object,
and does not infer current slot identity or interact with menus. The parent
channel remains valid for sampled object occupancy; no native slot is
established. The first ordinary in-world dialog test is documented below.

## Live selected-object dialog receipt — 2026-12-29

An ordinary owner-controlled test prim sent distinct dialogs to the human
viewer and the monitored agent after one owner touch (neither avatar
needed to sit). The viewer screenshot showed the human-control dialog
and the fixture's report of both sends. Independent inspection of the
supplied local dialog log found:

| Check | Result |
| --- | --- |
| Dialog rows (excluding header) | 1 |
| Recipient | Self, same monitored agent as prior evidence |
| Sender object ID | Exact match to the selected test prim |
| Message, channel, ordered button labels | Exact expected test values |
| Self-directed receipt index | 1 |
| Human-control message in self log | 0 |
| Monotonic receipt timestamp | 14.1151188 s after monitor start |
| Capture phase | baseline_capture |

**Pass for this ordinary self-directed receipt case and the observed
human-recipient negative control.** No menu response was required or
recorded. The capture is independent of AO baseline completion; its
baseline phase is preserved, not marked validated. The supplied dialog log was initially reviewed on its own; the matching
companion files were subsequently located and correlated below.
A different object's filtering was checked offline, not in this live
case. The dialog's displayed label is script text, not proof of physical
seat occupancy, persistent slot identity, or action execution. No raw
avatar/object identifiers, channel values, or viewer screenshot are
published.

### Companion artifact correlation (same live dialog session)

The owner's saved animation, seat and baseline files were located and
independently compared with the dialog log. All four share one session
identity; every animation and seat row belongs to the same self avatar.
All 113 animation rows match 113 seat rows exactly on the indexed event
and timestamps, with no independent periodic rows in this session.
The dialog arrived at 14.1151188 s on the shared monotonic clock. The
nearest seat observations were 468.2621 ms before and 531.8798 ms after
dialog receipt; both explicitly report no object parent. All 113 seat
samples report no object parent, and no sample is unresolved. Observed
wall-versus-monotonic relative-time residual stays below 1 ms for these
records (millisecond wall-clock precision). Baseline completion is false.

**Decision:** cross-stream session association and time alignment pass
for this touch test, but occupancy is absent in all sampled records.
This does not demonstrate a dialog label while the agent is seated.
A subsequent ordinary co-observation test should independently establish
a seat target and the corresponding seated agent, then obtain the
agent's own dialog while the sampled parent episode is active. It need
not repeat the already exercised child-parent classification or AO audit.
A received label remains an object-script claim, not simulator-certified
slot identity even when temporally associated with occupancy.

## Live ordinary seated-dialog acceptance — 2026-12-29

**PASS for the controlled ordinary fixture.** The operator installed the
diagnostic in the fixture root (link 1) and supplied its owner-only SEND,
STILL_OCCUPIED and COMPLETE messages. The fixture reported the monitored
avatar at its declared child target (link 2) at send time and at the
subsequent hold check. The two fixture identifiers and target matched the
private monitor evidence; the script's bracketed label matched that declared
seat. Minute-resolution viewer chat corroborates the test, not packet order.

All four local artifacts were independently checked using the shared
session identity and monotonic time:

| Observation | Result |
| --- | ---: |
| Animation rows | 89 |
| Seat samples | 90 |
| Exact indexed animation/seat joins | 89 / 89 |
| Independent periodic seat samples | 1 |
| Nonzero parent samples | 61 |
| Zero parent samples | 29 |
| Unresolved parent samples | 0 |
| Nonzero samples resolving to the fixture root | 61 / 61 |
| Direct parent equal to fixture root | 61 / 61 |
| Direct parent equal to declared child | 0 |
| Self-directed dialog rows | 1 |
| Expected sender, label, message, channel and ordered buttons | exact match |
| First sampled nonzero parent, elapsed | 11.512933 s |
| Dialog receipt, elapsed | 16.6335597 s |
| First sampled parent clearance, elapsed | 64.939624 s |
| Closest occupied sample before receipt | 25.4286 ms |
| Closest occupied sample after receipt | 974.3642 ms |

The bracketing samples are distinct, strictly on either side of the dialog,
for the same self avatar, session, and simulator, with the same nonzero
resolved fixture root. No intervening cleared parent, unknown sample, or
different root exists. The dialog text, sender and recipient match the
fixture's reported child-seat send. Wall-versus-monotonic relative-time
residual for the supplied rows is under 1 ms. The previous unseated touch
case remains the independent contrast.

The session ended without completing the baseline; object occupancy during
candidate capture is recorded. This is intentional for the receipt test
and confers no AO-baseline acceptance. Root-only reporting remains the
observed parent-channel limitation. No further root/child distinction
or AO audit is needed for this diagnostic.

**Bounded conclusion:** an ordinary scripted seat label can be received
while the agent is observed occupying the sending fixture's root, with
independent fixture evidence for the child sit target in this specific
case. The label remains furniture-asserted; the simulator parent sample
does not identify the child or independently verify the label. This is
not a test of third-party menu formats, ongoing slot identity,
participation in other actions, animation causation, or executable
menu control. Different-object negative filtering is tested offline,
not newly exercised here. Publish aggregate evidence only; retain raw
identifiers and messages privately.
