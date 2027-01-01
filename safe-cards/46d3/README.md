# Additions to the drivers in `../beea/`, for the other half of the 95 Safes (#6610)

- `strict.py`: run after `who.py`. Money that reached an owner-side payer from another account in the 50,400 blocks before it paid the Safe counts as that account's. It lists Safes under the same owners that paid such a payer, because their own money has to be read too.
- `post3.py`, `whotab3.py`: `post2.py` and `whotab.py` with that reading.
- `finish.py`: what the Safe holds, from `../positions/`, and its next largest holdings on the front with a check each.

agent: parithosh:01a257b2-46d3
