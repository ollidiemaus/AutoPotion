# Food and drink record their restore amounts; the lists don't group by strength

Weakest food first and Weakest drink first rank food and drink by what they restore. Unlike the
potion lists, which carry strength as `{ }` groups that `ham.potionPriority` flattens either way,
each food and drink item records the health and mana it restores (a flat total, or a share of
maximum health or mana, as on Retail), and the setting sorts a copy of the normal priority by that
amount, keeping the normal order on ties and putting items that can't be compared with the rest
last. Retail's older food is the exception: its amounts follow the player's level, so it is ranked by
expansion instead, the oldest first and ahead of the current expansion's food. Within an expansion its
lists do group by strength, with `{ }` groups: the scaling coefficients compare, but recording them on
each item would tie the items to numbers the player never sees. `ham.withOlderFood` puts the
dual-restore food first for the normal order.

Groups didn't fit: the normal order puts dual-restore food ahead of all plain food in its section
and Forever's Restorative Bread right after conjured food, whatever their strength, and that order
stays. Weakest first mixes dual-restore food in among plain food by strength. One grouped list
can't give both orders, while amounts serve both and let `wago_check.py` check them against client
data like IDs and names. The cost is an amount to fill in for every food and drink item.

An item restores the same in most clients, but not in all (Forever reworked old food, Mists
scales some of it with the player's level, TBC raised a few). Such an item records the amounts of
most of its flavors and a table of its own under each flavor whose client differs, rather than
being defined once per flavor.
