# Swapping the code of an account that the one-time-signer route calls (#5898, #5330)

In three recorded runs, two in `../owner-set-signers` and one in `../one-time-signer`, the new owner `C` calls an account that runs code through an EIP-7702 delegation while a fresh key `K` has power:

- `bridgemanager-189d2ea2`: `C` passes ownership to `K` and then calls `K`.
- `rewards-086b9734`: `C` makes `K` the signer and then calls the claimant's account.
- `tokenbridge-884edd76`: `C` lists `K` as a signer and, after the payout, calls `K` so that it leaves the list. Only `K` itself can do that.

`C` approves the calls. It doesn't check which code the called account runs. The pending transaction already shows `K`'s signature and the signed delegation. A forger who recovers those keys before the transaction lands can point the account at code of his own first. The transaction's own authorization then has a used nonce and is skipped, and `C`'s calls still run.

| Test | Result |
|---|---|
| `Swap189.test_swapped_code_takes_ownership` | The forger owns the bridge |
| `SwapRewards.test_swapped_code_takes_everything` | The forger holds all the WETH |
| `TokenBridgeTest.test_swapped_code_keeps_the_key` | `K` stays on the signer list, and the forger takes the 670.13 MINTYS the payout left in the bridge |
| all three `test_guarded` | With one more rule in `C`, the swapped transaction is refused and an unswapped one pays |

The rule: `C` compares the code hash of the account it calls with `0xef0100` and the approved code's address, before it lends control.

This needs a forger who recovers a key while the transaction is pending. A forger who can't do that, or who never sees the transaction before it lands, can't use it. Routes where `C` uses `K`'s signature itself and calls no delegated account aren't affected.

The third contract's signers are passed in as `S1=0xb2b68cabfbff48d02e6bceed78e59683f0ee1755 S2=0x7e82595806fb2af307452dad0dcb9df4b94f6439`, both sent as their own accounts at block 26,700,000.

`S1=… S2=… RPC=<archive node> bash run.sh` repeats the tests. `Swap.t.sol` and `TokenBridge.t.sol` are new; the other tests are copies.
