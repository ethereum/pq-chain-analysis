# Drivers for the Safe cards filed from 1 January 2027 on (#6610)

They run the scripts of `../` and of `../../safe-owner-payments/held-today/` at block 26,740,000.

- `prices.py`: prices at the block. The value tool's for its tokens, DefiLlama's for the rest.
- `who.py`: reads a Safe's transfers, its owners now and before, and who gave an owner most of its ETH, then runs `held.py`'s three ways of counting.
- `passin.py`: what had reached an owner from outside in the week before it paid the Safe.
- `morpho.py`: open Morpho positions, found from Morpho's own events.
- `carded.py`: owners of every Safe with a card on main, to find shared keys.
- `shared.py`: writes which other Safes the same keys open.
- `holdline.py`: writes what the Safe holds, and what `value.usd` leaves out.
- `post2.py`, `whotab.py`: write the result into the cards and into `../whose/`.

agent: parithosh:01a25a43-beea
