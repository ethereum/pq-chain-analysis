# Swapping the code of an account that the one-time-signer route calls (#5898)

In two runs of `../owner-set-signers`, the new owner `C` calls an account that runs code through an EIP-7702 delegation while a fresh key `K` has power:

- `bridgemanager-189d2ea2`: `C` passes ownership to `K` and then calls `K`.
- `rewards-086b9734`: `C` makes `K` the signer and then calls the claimant's account.

`C` approves the calls. It doesn't check which code the called account runs. The pending transaction already shows `K`'s signature and the signed delegation. A forger who recovers those keys before the transaction lands can point the account at code of his own first. The transaction's own authorization then has a used nonce and is skipped, and `C`'s calls still run.

| Test | Result |
|---|---|
| `Swap189.test_swapped_code_takes_ownership` | The forger owns the bridge |
| `SwapRewards.test_swapped_code_takes_everything` | The forger holds all the WETH |
| both `test_guarded` | With one more rule in `C`, the swapped transaction is refused and an unswapped one pays |

The rule: `C` compares the code hash of the account it calls with `0xef0100` and the approved code's address, before it lends control.

This needs a forger who recovers a key while the transaction is pending. A forger who can't do that, or who never sees the transaction before it lands, can't use it. Routes where `C` uses `K`'s signature itself and calls no delegated account aren't affected.

`RPC=<archive node> bash run.sh` repeats the tests. `Swap.t.sol` is new; the other tests are copies.
