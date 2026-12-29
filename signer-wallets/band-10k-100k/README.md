# Contracts holding $10,000 to $100,000 with only a migration card: what forged signer keys take

Read and run at block 26,732,540. Each run gives the attacker the keys of the signers the contract trusts and checks
three refusals: one key short, one key used twice where several must sign, and the same call without the trusted keys.

**Method.** `cr.py` puts test keys in the signers' storage slots (or in the code where the signer is a constant), signs
the digest the contract asks for and calls it, so any archive node can repeat it. `pcx.py` is the quicker screen: a
stand-in at the `ecrecover` address reads a test key as the real signer. The digest comes from the source, or from the
stand-in reverting with it, or from the gas it burns (`leak.py`) when the contract hides the failure.

| Contract | What must be forged | What the attacker takes in the run |
|---|---|---|
| RFQVaultExecutor `0x97caca78` | the solver signer | 73,663 USDC, all |
| Ethen `0xf4c27b8b` | a depositor and the site's signer | 27.40 ETH, the largest deposit |
| SmartWalletUpgradeableV2 `0x468ac716` | one moderator | 40,269 USDC, all |
| vault `0x7ed67981` | the signer and the withdrawer's account | 53,327 USDT, all |
| DepositVault `0x7c509ab4` | two administrators | 14.92 WETH, all |
| pool `0xb9feaf34` | the signer | 41,681 USDC, all, paid a day later |
| Degens `0x88888888` | a user | the 115 DAI a user approved |
| CEXISWAP `0x11ac75b6` | the quote signer | 0.74 WBTC, all |
| SportCrypt `0x37304b0a` | a depositor (the run also uses an administrator to settle at once) | 3.98 ETH, the largest deposit |
| Crate `0x5c29376a` | the claim signer | 7,235 USDT, one partner's rewards |
| treasury `0xe9c814cc` | the fixed signer | 20.39 WETH, all |
| Resolver `0x7411f667` | the fill signer; a CoW solver sends it | 20,863 USDC, all |
| wallet `0x10735575` | the order signer | 7.09 WETH and 1,470 LINK, all |
| WStock3 `0x15c5f0f1` | the price signer | 14.90 ETH, all |
| vault `0x0223b345` | the fixed signer; a CoW solver sends it | 6.34 WETH, all |
| StakingManager `0xa1c4d914` | the fixed signer | 20,100 USDT, all |
| SealedArtMarket `0x2cbe14b7` | a buyer and the sequencer | 0.49 of a buyer's 0.5 ETH |
| KyoDepository `0x7548fcd0` | the settlement signer; the router sends it | 8.66 ETH, all |
| vault `0xd5e22e22` | the signer | 15,379 of 15,380 USDC |
| UniversalLockBoxL1 `0x86734d2f` | the verifier and the relayer's account | 9.50 WETH, all that is locked |
| CoordinationPaymentChannels `0x2f06f0df` | the claim signer | 3.43 of 8.59 WETH |
| multisig `0x1f2788f8` | three of four owners | 8.01 ETH, all |
| GeniusVault `0xab5ff3bc` | an orchestrator | one past order's refund, 1.28 USDC, again; 7,021 USDC can go this way |

**Routes out that were run** (`cr3.py`): the owners of `0x86734d2f`, `0x2f06f0df` and `0x1f2788f8` can hand over to a
contract that uses each signer once. The used key then fails.

**Nothing to take in a run:** the options exchange `0x03cc979c` credits a forged voucher of 1,000 units and refuses
1,001. The two claim contracts `0x1a170e3b` and `0xe44fc87c` need the user's key and the platform's, and pay at most what
that user has left. dexBlue `0x00000000` has its market closed, so no signed order settles. `0xaea5fa28` lets its three
signers move at most 775.70 USDT.

**Read, not run:** `0x99fa02b3` (a liquidation that a role holder sends), `0x07964f13` (a quote of a fee), `0xc4df68e5`
(mints at the oracle's price for listed users), `0x12617f31` (a discount), `0x136d841d` (reward weights), `0xc1251023`
(ten minutes' priority), `0xcfeb4011` (pays its own token only), `0x5bd25d2f` (mints), `0x09becf6e` (a role holder
sends the user's order), `0xcb99c58f` (also needs the rollup's proof), `0xaaaaaace`, and `0xc5a6349a`.

The scripts expect a node gateway on port 8546, the files in `../scripts`, and a list of addresses in `/tmp/w9`.
Ratings are not part of this record.
