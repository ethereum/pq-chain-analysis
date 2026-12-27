# Option venues: who still has approvals, and what a forged signature takes

For #3418's cards on Hegic's Facade, Ribbon's Swap and Aevo's OTC wrapper. Everything is read or run at block 26,650,000.

**Approvals** (`allowances.tsv`). One line per live allowance to one of the three contracts, from every `Approval` log that names one of them as spender up to block 26,718,206. `spendable` is the smaller of the allowance and the approver's balance.

| Contract | Accounts with something spendable | Spendable |
|---|---|---|
| Facade `0xd56b5a63` | 75 | 212,230.939997 USDC (74 accounts), 0.005 WETH (one account) |
| Swap `0xeb8cab2f` | 36 | 59,842.011703 USDC, 16.255251 WETH, 0.31723846 WBTC, 151.917427 AAVE, 0.198931 rETH, 3.104837 UNI |
| OTC wrapper `0x5feda534` | 11 | 968.458142 USDC |

Read for seven tokens: USDC, USDT, WETH, WBTC, rETH, AAVE and UNI. Swap's approvers also approved 978 other tokens, mostly option tokens, whose allowances were not read.

**Facade** (`facade_fake_pool.py`, output `facade_fake_pool.txt`). A stand-in user holds 1,000 USDC and approves the Facade. The forged request, signed with the stand-in's key, names a pool the forger wrote: it sets the price at 1,000 USDC and then collects the tokens the Facade approved for it (`poolApprove` is open to anyone). The real forwarder relays it, and the user's 1,000 USDC end with the forger. The same request signed by another key is refused with "FWD: signature mismatch".

**OTC wrapper** (`otc_execute_order.py`, output `otc_execute_order.txt`). A stand-in buyer with 1,000 USDC approved places a new order, and the listed market maker `0x54c39a7f` fills it with USDC collateral. All 32 WETH and WBTC runs pass (puts and calls, 130,000 and 400,000 USDC of collateral, two expiries), and the buyer's 1,000 USDC go to the market maker less a fee of about 46 USDC. The third listed underlying, `0x3832d2f0`, has no price any more, so its eight runs stop at `placeOrder`.

`role.py` reads the node; set its address in `U`.

**Cega** (`0x7a67d5eb`). The last recorded status of all 506 vaults, from the router's `CommonVaultStatusUpdated` and `VaultStatusUpdated` logs of blocks 18,670,829 to 26,650,000:

| Last status | Vaults |
|---|---|
| Deposits open | 6 |
| Awaiting settlement | 6 |
| Settled | 1 |
| Fees collected | 1 |
| Withdrawal queue processed | 240 |
| Zombie | 252 |

None is in "traded", the status in which the final price is first read. `getVault` shows all six in "awaiting settlement" as defaulted, and `settleVault` refuses a defaulted vault. Five of them use Pyth and hold nothing; the sixth, `0xda210be5`, holds 1.108 units of its asset and uses Pendle, not Pyth. The router's last log of a vault's status is at block 21,535,507.
