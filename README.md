# The one-time-signer route, run on five bridges (#5330)

A contract that can only change its ECDSA signers can still be put behind another check: its administration hands
control to `PQ.sol`, which acts only on a hash-based (Lamport) signature. In one transaction it installs a throwaway
signer, pays out and removes that signer again. Runs on a mainnet fork (anvil) at block 26,700,000, with every contract
running its real code and called as its real owner or signers.

| Contract | Script | Result |
|---|---|---|
| `0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062` (cBridge copy) | `pq1.py` | Two batches, the second 12 seconds after the first, pay out all USDC, USDT and WETH |
| `0x5427fefa711eff984124bfbb1ab6fbf5e3da1820`, `0xb37d31b2a74029b5951a2778f959282e2d518595`, `0x7510792a3b1969f9307f3845ce88e39578f2bae1` (Celer) | `pq1.py` | A batch after six days is refused; two batches, seven days apart, pay out all their USDC |
| `0x884edd7637165c24149aeb91aabb71e25d2a1edf` (TokenBridge) | `pq3.py` | After both signers hand over, two batches take all MINTYS out of the bridge. The token charges a transfer fee, so the script forwards 80% to the receiver and leaves the rest in the new contract |

A batch whose receiver was changed is refused in every run. For the first four, so is the throwaway signer's signature
sent straight to the bridge, before and after the batch.

What the runs do not show: the ownership transfer is sent as the owner's account. For Celer that is its governance
contract, whose vote (four of six voters) was not run here. The Celer batches moved USDC only.

`pools-run.log` is `pq1.py`'s output, `tokenbridge-run.log` is `pq3.py`'s.
Run: `forge build` with `PQ.sol` in `src/`, anvil forked at the block on port 8611, then the script.

- `owner-check-bridges/bridge-10248cd8-guard/` (2026-12-28, StampD): the delegated-code guard run on `bridge-10248cd8` itself, without guard (theft) and with guard (refused; genuine payout passes).
- `owner-check-bridges/dbridge-a7c14010/` (2026-12-28, StampG): the route on `dbridge-a7c14010` through its admin Safe's own `execTransaction` (the deployer lost the admin role at block 26,344,174).
