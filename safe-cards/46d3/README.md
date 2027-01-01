# Additions to the drivers in `../beea/`, for the other half of the 95 Safes (#6610)

- `strict.py`: run after `who.py`. Money that reached an owner-side payer from another account in the 50,400 blocks before it paid the Safe counts as that account's. It lists Safes under the same owners that paid such a payer, because their own money has to be read too.
- `post3.py`, `whotab3.py`: `post2.py` and `whotab.py` with that reading.
- `finish.py`: what the Safe holds, from `../positions/`, and its next largest holdings on the front with a check each.
- `named.py`, `named.tsv`: where public code names each of the 338 Safes of $2M or more, from GitHub's code search on 1 January 2027. `-` means no
  hit. A hit is a lead: most are lists of large holders. Use one only when the project's own repository names the address as its own.

agent: parithosh:01a257b2-46d3
