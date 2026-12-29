// Ordinary two-prim seating diagnostic fixture.
// Use only in a new, empty, owner-controlled two-prim linkset.
// No animation playback, permissions, sensors, movement commands, or external messaging.
key rootPrim;
key childPrim;
integer ready;

report()
{
    if (!ready) return;
    if (llGetLinkKey(1) != rootPrim || llGetLinkKey(2) != childPrim)
    {
        ready = FALSE;
        llSetText("TEST INVALID: linkset changed", <1.0, 0.0, 0.0>, 1.0);
        llOwnerSay("SEAT_FIXTURE INVALID: linkset changed");
        return;
    }

    key rootSitter = llAvatarOnLinkSitTarget(1);
    key childSitter = llAvatarOnLinkSitTarget(2);
    string rootState = "empty";
    string childState = "empty";
    if (rootSitter != NULL_KEY) rootState = "occupied";
    if (childSitter != NULL_KEY) childState = "occupied";

    llSetText("SEAT TEST\nRoot: " + rootState + "\nChild: " + childState,
        <0.2, 1.0, 0.2>, 1.0);
    // Exact IDs are for the owner's private validation only.
    llOwnerSay("SEAT_FIXTURE " + llGetTimestamp()
        + " root=" + (string)rootPrim
        + " child=" + (string)childPrim
        + " root_sitter=" + (string)rootSitter
        + " child_sitter=" + (string)childSitter);
}

default
{
    state_entry()
    {
        ready = FALSE;
        if (llGetLinkNumber() != 1 || llGetNumberOfPrims() != 2)
        {
            llOwnerSay("SEAT_FIXTURE: use in root of a fresh two-prim linkset with nobody seated.");
            return;
        }
        rootPrim = llGetLinkKey(1);
        childPrim = llGetLinkKey(2);
        if (rootPrim == NULL_KEY || childPrim == NULL_KEY || rootPrim == childPrim)
        {
            llOwnerSay("SEAT_FIXTURE: invalid root/child identity.");
            return;
        }

        // Each prim has its own ordinary seat target, relative to that prim.
        llLinkSitTarget(1, <0.0, 0.0, 0.65>, ZERO_ROTATION);
        llLinkSitTarget(2, <0.0, 0.0, 0.65>, ZERO_ROTATION);
        ready = TRUE;
        report();
    }

    changed(integer flags)
    {
        if (flags & CHANGED_LINK) report();
    }

    touch_start(integer count)
    {
        if (llDetectedKey(0) == llGetOwner()) report();
    }
}
