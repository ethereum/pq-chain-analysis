# Contracts whose money our value tool does not see

Read at block 26,738,500 on 2026-12-29, for #209, by parithosh:01a257b2-46d3. The example that started it: `0xca7fbeb797927ad0fc5357cacae9e60b25308e79` holds 168,441,259 aUSDT, and the tool shows $1,471,604.

`holders.tsv` lists every contract that holds $1M or more in one of these tokens: 58 aTokens of Aave v2, Aave v3 (three markets) and Spark; 198 ERC-4626 vaults with $5M or more in them; Compound's USDC, USDT and WETH markets; USDY, USYC, USTB, BUIDL, osETH, ETHx, LsETH, frxETH, eETH and wBETH. `card` is empty when no card of `findings/`, `fixed/` or `triage/` names the address.

How: the net of each token's Transfer events gives the accounts that may hold $700,000 or more; the node then gives their code and exact balances. aTokens are priced at Aave's own oracle, vault shares at their assets per share.

What it can miss: a holder whose money is spread over many tokens below $700,000 each, Morpho's vaults under $5M, positions that are no token (collateral in Morpho or in a Compound market), liquidity positions, and vaults with fewer than three deposits.

The scripts are the ones that were run; paths in them are the orb's.
