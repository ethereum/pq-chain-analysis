# Contracts whose money our value tool does not see

Read at block 26,738,500 on 2026-12-29, for #209, by parithosh:01a257b2-46d3. The example that started it: `0xca7fbeb797927ad0fc5357cacae9e60b25308e79` holds 168,441,259 aUSDT, and the tool shows $1,471,604.

`holders.tsv` lists every contract that holds $1M or more in one of these tokens: 58 aTokens of Aave v2, Aave v3 (three markets) and Spark; 198 ERC-4626 vaults with $5M or more in them; Compound's USDC, USDT and WETH markets; USDY, USYC, USTB, BUIDL, osETH, ETHx, LsETH, frxETH, eETH and wBETH. `card` is empty when no card of `findings/`, `fixed/` or `triage/` names the address.

How: the net of each token's Transfer events gives the accounts that may hold $700,000 or more; the node then gives their code and exact balances. aTokens are priced at Aave's own oracle, vault shares at their assets per share.

What it can miss: a holder whose money is spread over many tokens below $700,000 each, Morpho's vaults under $5M, positions that are no token (collateral in Morpho or in a Compound market), liquidity positions, and vaults with fewer than three deposits.

The scripts are the ones that were run; paths in them are the orb's.

## Who controls the ones without a card

`owners.txt` has one line for each of the 308 uncarded contracts, the largest first. Known Safe forms are left out, because they name their owners themselves. A line gives the money, the address, the source's name, and every account the code names as in charge, followed until a plain account, a Safe, a timelock or a contract with no owner of its own. `C1234{}` is a contract of 1,234 bytes that names no further owner. `chain.py` is the script.

Read by hand after that, for a signature, a proof or a message from another chain on the way to the money:
- **One new find.** The Spark position `0x08e7d7c6ee9ffbdbcbc211284518b592e9d57f29` belongs to `0x830e61cf1b9e8f73957781d75f01ee619e77bb64`, a 2-of-3 wallet that recovers its second signer with ecrecover. It gets an entry.
- The other chains read end at plain accounts, Safes, timelocks, access managers or a contract that only one of those may call.
- Where a contract's own verified source recovers a signature, it is for permits on its shares: Yearn's TokenizedStrategy, Curve's stableswap pools, Pendle's wrappers and one Tokemak vault. This was read for the last 113; the larger ones were read by hand.
- Not settled: a contract whose code isn't verified and names no owner may still have one under another name.
