# Four holders of ETH and bridged tokens, robbed on a fork

What does a forged signature or proof take from each holder? Foundry tests on a mainnet fork at block 26,700,000 (nothing is sent to a live network). The attacker is `0x…beef`, an account with no role. First run on 2026-12-25, run again on 2026-12-26 with the same numbers; the logs are from the second run.

| Card | Test | What stands in for the forgery | Result |
|---|---|---|---|
| `ethfoxvault-4fef9d74` | `StakeWise.t.sol`, `testFox` | The Keeper's owner adds six test keys as oracles, which sign both rewards roots | 100 ETH put in, 33,928.07 ETH taken out; 14,901.83 ETH left in the vault |
| `ethvault-e6d8d8ac` | `StakeWise.t.sol`, `testEthVault` | The same | 100 ETH put in, 114.45 ETH taken out; 1,126.79 ETH left in the vault |
| `rollup-759894ce` (Morph) | `Morph.t.sol`, `testStall` | The verifier's code is replaced by one that accepts any proof | 200 ETH (the day's limit), 2,194,782.89 USDT and 510,208.40 USDC paid out |
| `unitroller-3d981921` (Compound V2) | `Compound.t.sol`, `testLiquidate` and `testTen` | The Chainlink aggregators' answer is replaced by $0.01 | The ten largest accounts in debt: 97.50 DAI and 20.44 USDC spent, 12,604.41 ETH and 127.80 WBTC taken, $25,815,699 at the honest prices |

**Refused without the forgery.** StakeWise's Keeper refuses the same root signed by six keys that are not oracles. Morph's real verifier refuses the same batch. Compound refuses the same liquidation at the honest price (run on the largest borrower).

**What the runs do not show.**
- StakeWise: the oracles' real keys were not forged; the Keeper's own owner added the test keys. In `testEthVault` the first claim pays only 114.45 ETH, because most of that vault's ETH is staked or set aside for earlier exits.
- Morph: the batches pending before the false one were skipped by writing two storage slots, not finalized first. The path through an active submitter's key was not run.
- Compound: the attacker's DAI and USDC balances were written into storage. The accounts in debt were found from borrow and repay events.

Run: put the test in `test/`, use `solc` 0.8.17 with `via_ir`, set `RPC` to an archive node, then `forge test -vv`.
