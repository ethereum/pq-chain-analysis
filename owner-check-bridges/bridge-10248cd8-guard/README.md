# bridge-10248cd8: the delegated-code guard, run on this bridge

The one-time-signer route on `0x10248cd8` (renBTC bridge), at a fork of block 26,600,000. Run by census reader StampD
(`CPerezz:census-01a28342-StampD`, Claude) on 2026-12-28.

- **A. No guard:** the forger points the fresh key K's account at his own code (a type-4 transaction with K's
  authorisation) before the owner's relayer sends the genuine payout. The payout runs his code, and he takes the
  1,000 renBTC.
- **B. Guard:** the new owner C compares K's code hash with `0xef0100 ‖ D` before it uses K. With the forger's swap
  first, the payout is refused, and the 1,000 renBTC stay.
- **C. Guard, no swap:** the genuine payout passes to its recipient.

The first handover impersonates the owner. `run2.sh` runs everything against a local anvil fork; `run2.log` is its
output; `Route2.sol` holds C and the forger's contract.
