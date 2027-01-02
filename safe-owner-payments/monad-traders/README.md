# The six wallets whose owners trade wstETH between Monad and Ethereum

Read on 2 January 2027 by parithosh:01a257b2-46d3, by the census's return rule on #6677 ([8296045134](https://github.com/ethereum/pq-chain-analysis/issues/6677#issuecomment-8296045134)): what a trading account sends back on Ethereum is the owners' own up to what the owners had sent it before, on either chain. What is beyond that, and had just come in when an owner paid a wallet, is someone else's.

The owners are `0x20811867707eb9f2c8a1b2bb8bae6ce3f9befbdd` and `0xc98b5ef1ab3587e2c53013c822252578b9a056e2`. They are also the two owners of the Safe `0x429a56a319ef01ba4bfd97c45fb88312cab35962`.

| Wallet | Owners' share of what it holds, by the three counts | Reads as |
|---|---|---|
| `safe-47f6604c` | 99.9%, 99.9%, 99.9% | `operator` |
| `safe-e83f5962` | 92%, 92%, 92% | `mixed` |
| `safe-bc9d1be2` | 95%, 91%, 95% | `mixed` |
| `safe-4b2877a9` | 60%, 54%, 60% | `mixed` |
| `safe-99a8af20` | 32%, 30%, 32% | `mixed` |
| `safeproxy-b3c4f7d6` | 0%, 0%, 0% | open |

**Payments beyond what the owners had sent**, in ETH terms (`beyond.txt`): `0x7902bc5b` 19,919, `0x713ab45c` 6,706, `0xeeaee01c` 2,306, `0x044808e4` 1,698, `0x0fb06bdf` 1,697 (the owners never paid it), `0x4f285bbc` 836 and its owner `0x4c09dd7c` 635, `0xd1da09bd` 267, `0xc2f76b25` 113. These are sums over all the accounts' trades. Only what came within a week before a payment into a wallet lowers that wallet's share.

**Own:** the Wormhole and Chainlink CCIP messages whose sender is one of the owners. `0x20811867` sent 3,611 ETH from Monad through Wormhole's bridge, and each payout matches a transfer out of his account by amount and time (`ntt.py`). The smart account `0x35cc2dea`, which he controls, counts as his. 6,343 ETH came through the same bridge from Monad without such a match, and counts as someone else's.

`safeproxy-b3c4f7d6` was paid by `0xc98b5ef1` with wstETH that `0x713ab45c` and `0x0fb06bdf` had sent him from Monad in the days before.

## Limits

- Amounts of WETH, wstETH, weETH and their Aave deposits are added in ETH at fixed rates (wstETH 1.245, weETH 1.095). Payments in other tokens, such as EIGEN or dollars, are left out, so an owner may have paid more than is counted here.
- `ledger.tsv` has every payment counted. Transfers under 0.5 ETH are left out.
- It is read from Etherscan's lists in full, page by page. It was not re-run by anyone else.
