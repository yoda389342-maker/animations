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
