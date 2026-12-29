# Can the account that must replace the key still act? (#6053)

The scripts behind the holder check of the "rotate" cards in `fixed/` (8,156 cards), with 51 upgrade-only and oracle-signer cards added. State at block 26,438,999, or at the card's own block when it is later. They are kept as used: paths are those of the machine they ran on, and the node is a local gateway.

- `cards.py`: which account each card's replacing call depends on.
- `safes_lib.py`, `safes.py`: whether an account can act. A Safe can when enough of its owners can, followed through Safes that own Safes. The zero, `0x…dead` and precompile addresses can't.
- `tl3.py`: timelocks, with a live proposer and executor.
- `callers.py`, `probe2.py` to `probe4.py`: run the card's replacing call from the accounts found in its getters, roles, logs and senders, and from a stranger who must be refused.
- `selfg.py`: setters that only the contract itself may call.
- `hr.py`: `hasRole` for every account that could hold a role without a log.

What they don't cover: a call the scripts couldn't build arguments for was read by hand, in the card's checks or the source. A plain account is taken as live, whether or not it has sent a transaction (AGENTS.md).
