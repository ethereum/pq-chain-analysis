# Whose money four contracts hold

Read at block 26,732,540, from every USDT and USDC transfer into and out of the vaults up to that block (Etherscan's
token transfer list). For each vault, what came in less what went out equals its balance, so all of it was paid in by
the accounts counted here.

| Vault | Token | Accounts that paid in | Paid in | Accounts paid | Paid out | Balance | Largest payer |
|---|---|--:|--:|--:|--:|--:|--:|
| AssetVault `0x850a21e4` | USDT | 27 | 210,495 | 14 | 41,023 | 169,471.83 | 99,543 |
| AssetVault `0x850a21e4` | USDC | 7 | 57,288 | 3 | 6,919 | 50,368.75 | 49,975 |
| SunperpVault `0x4d1be6c3` | USDT | 91 | 38,628,009 | 124 | 38,420,315 | 207,694.31 | 20,060,012 |
| SunperpVault `0x4d1be6c3` | USDC | 14 | 12,171 | 7 | 560 | 11,611.81 | 10,000 |
| DEXVaultV1 `0xec0377a6` | USDT | 1,220 | 1,615,758 | 820 | 1,170,206 | 445,551.37 | 229,553 |
| DEXVaultV1 `0xec0377a6` | USDC | 368 | 819,003 | 172 | 647,156 | 171,847.13 | 149,897 |

**What this doesn't show.** The vaults keep no ledger on chain of what each user is owed. What the operator has earned
in fees, or paid in from an account of its own, is not marked. AssetVault's largest payer, `0x6429c5bc`, paid in about
$149,500 and took nothing out; nothing found ties it to the operator (it doesn't hold the admin role and didn't create
the vault).

# Native's credit vault, `0xe3d41d19`

Deposits are shares of one token per asset. For USDT, `0x4e041b2e`, 4,241,250.56 USDT were deposited, and the wrapped token
`0xc31daeeb` holds 4,240,313.16 of them. The wrapped token has a supply of 4,050,167.59.

| Holder of the wrapped token | Holds | Share | Who |
|---|--:|--:|---|
| `0xc91807c5` | 2,726,056.86 | 67.31% | Native's DepositWithdrawVault, where users deposit |
| `0x011c9922` | 956,811.09 | 23.62% | an owner of Native's Safe `0x83fc28e6` |
| `0x0035ce4f` | 49,991.73 | 1.23% | a contract |
| `0x7f341ccb` | 41,170.91 | 1.02% | an account without code, no owner of the Safe |

`reserveFees`, Native's own fee reserve in the vault, reads 0 for USDC, USDT, WETH and WBTC, and `feeWithdrawer` is unset.
