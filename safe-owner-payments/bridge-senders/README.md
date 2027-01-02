# Who sent the money that reached an owner over a bridge

Read on 1 and 2 January 2027 by parithosh:01a257b2-46d3, after the census's bridge rule ([#7194, 8290143129](https://github.com/ethereum/pq-chain-analysis/issues/7194)). A bridge payout is the source-chain sender's money. It is the owner's own only when that sender is the owner's own plain account at the same address, and no other account had just paid him there.

`bridge.py` read the 285 wallets answered `operator` or `mixed`: what reached an owner over a bridge or from an unknown contract in the week before he paid the wallet (`bridge.tsv`). `share2.py` counted the owners' share of today's holdings again without that money, by three counts: in proportion, newest first, and owners' money last (`shares.tsv`: columns 4 and 5, before and after). The senders were then read on the other chains by hand.

## Senders that are not the owner

**`gnosissafel2-79710df1`.** Every large payment that reached the owners' funder `0x700479d9abe9ac4bf13b7682a32f87f65836648b` came out of a contract that delivers cross-chain swaps, $18.7M in all, and so did the $1.9M that reached owner `0x9786fb602bffe86864ae5f8c1aa918c6659f1449`. THORChain names one sender: the Tron account `TTnjtgHTMBSGvkTGVP7ipp1h2WkpVWAQk2`, for 994,605 USDT and 356,747 DAI. Nothing ties it to an owner. The others were not found.
To read it again: `https://gateway.liquify.com/chain/thorchain_api/thorchain/tx/C3E265A9552348171754B979DFD1BEB0C56ECDFCC7BBC30E95F087A66F43ABB4` and the same with `A9630F62F3609E442769B55F3F840468BE97F007F7F1C49559F665F8423BB0AC`. The hashes are the memos of Ethereum transactions `0xce46a03f1e8e99398aaeaa6861c7ec28da6221960ecf5ac83ee6e464f419c72e` and `0x0e370b36fe…` (block 25,784,557).

**`safe-0a671a76`.** The owner `0x3a3693c90dac7aea35304cb6a67b90b8e376c8b8` burned AAVE on Polygon and took it out on Ethereum. That AAVE had been deposited to him on Polygon hours before, in ten deposits by the plain account `0x8036e34df1af66891f9e4067fa19b607a4b8c78d`, in Ethereum blocks 20,816,438 to 21,523,345. Owners' share without it: 0.14%, 1.03% and 0.14%.
To read it again: AAVE `Transfer` logs to Polygon's bridge `0x40ec5b33f54e0e8a33a975908c5ba1c14e5bbbdf` in those blocks; each transaction's input names the owner.

**`safe-ba2d64d5`.** The owners passed on the Safe's own money. On 30 September 2025 the Safe sent 302,808 USDT to owner `0xf227fa8db407f7ff6da18d0bc5691f3bfb4a5423`, who sent it to Plasma and into the Safe's own address there. On 12 November it came back through owner `0x622902e49064a728f58a92c335f7bf7c13bdf76e`. On 18 December the Safe's own address on Linea sent 102.5 ETH to `0xf227fa8d`, who brought it to Ethereum and paid it in. Owners' share without it: 0, 0, 0.
To read it again: the Safe's transfers on chains 9745 and 59144 (`acc.py`).

**`safe-295ef187`.** The 1,098,764 USDT that reached `0x5c7be85bfb5370df898ed2fd0181d892d9d4e8a9` came from Tron. LayerZero names the sender `0xeef76aa9…`, another account. Owners' share without it: 0, 0, 0.
To read it again: `https://scan.layerzero-api.com/v1/messages/tx/0xd2446af090144d8889a8436495eb8a7902c96cf0b105a8213e07dd116a20f361`.

**`gnosissafe-5ef87dec`.** Owner `0x6724ee57a4084e0539355278385be20848bdaa59` brought 1,299.99 ETH ($2.0M) from Arbitrum on 12 May 2024. He had received it there on 5 May from `0x1201a4e62ec4a6154390daa484894cb0c39f755c`, which had it seven minutes before from `0x2312a4e62ec4a6154390daa484894cb0c39f866d`. Each of the two accounts sent one or two transactions in its life. Owners' share without it: 64%, 67% and 64%.
To read it again: both accounts' transactions on chain 42161.

**`gnosissafe-a6e77a92`.** Relay paid its owner `0xa465900f5eb9aacdbac1b956fd7045d02b4370d4` $2.2M on 28 May 2026 (Ethereum blocks 25,195,851 to 25,195,911), and the plain account `0xe930f0a5f0d8faeef659c2617b718ff701a1f4db` sent him 402.8 ETH on 23 May. He paid the Safe within days. Who sent the Relay payments was not found: Relay's API now needs a key. Owners' share without both: 5%, 0% and 5%.

**`gnosissafe-c730fed6`.** Owner `0x25c60ea249854043410cf1ba40c69f6ccb813291` got 7,992 wstETH ($15.3M) in block 26,643,864 from `0x4004c7241c0b8d3a840a384b818288a7d61b8101` and passed it on. That plain account never sent an owner ETH, and had itself just bought the wstETH with 10,000 ETH. Most of the rest came from `0x7d6149ad9a573a6e2ca6ebf7d4897c1b766841b4`, which funded the owner. The two accounts share a counterpart, `0x1c11ba15939e1c16ec7ca1678df6160ea2063bc5`, and nothing nearer. Owners' share without it: 94% by each count.

**`gnosissafe-75c97a4b`.** Its owner `0xc58f53df7411f58afe5b2965bd2c67a7b5632368` took 1,259 ETH ($1.9M) out of the privacy pool Railgun in block 24,394,536 and paid it in. The pool hides who put it there, and the owner's account never paid into the pool. Owners' share without it: 60%, 55% and 60%.

**`gnosissafe-27b06e8d`.** Its owner `0x98948d87362b4baee7c0431a3ebaf53b1955b05e` took $682,000 out of Railgun within a week of paying the Safe (blocks 25,590,697 and 25,790,022), and never paid into the pool from that account. Owners' share without it: 56%, 58% and 56%.

## Senders that are the owner, or payouts that are his

- `safe-10ce7e33`: the owner sent his own ETH through an exchange and brought the USDC back from Arbitrum.
- `gnosissafel2-4e4f73f5-staked-eth`: cBridge and Across name the owner as the sender.
- `safeproxy-95450c7b`: he had put 31.0 ETH and 46,726 USDC into a trading position on Base and took out 33.5 ETH and 40,020 USDC.
- `safe-32013a1c`: LayerZero and Mayan name the owner as the sender.
- `gnosissafe-ddf6b569`: LayerZero and Mayan name the owner as the sender. The largest sum was his own lending deposit on Linea.
- `gnosissafe-e1f3f93a`: an exchange's payouts, and a smart account whose owner is the owner.
- `safe-86b66a4a`: of $143,000, $122,000 was ETH the owner had held on BNB Chain for the week before. The last $20,731 was not read, because BNB Chain's public node stopped answering.
- `safe-9f0f855a` and `safe-dd84a24e` stay `mixed`. LayerZero and Chainlink's CCIP name the owner as the sender of most of it. Without the payouts whose sender is another account or unknown, the owners' share is 12%, 7% and 12% for the first, and 31%, 30% and 31% for the second.

## Not settled

- **Exchanges run by contracts.** The owners of `safe-adb2e162` ($1.41M) and `safe-ed795311` ($1.13M) were paid by Lighter, and neither had paid into it from that address on Ethereum. If such a payout counts only up to what the owner put in there, both go open.
- **Six wallets of one operator:** `safe-e83f5962`, `safe-bc9d1be2`, `safeproxy-b3c4f7d6`, `safe-99a8af20`, `safe-4b2877a9`, `safe-47f6604c`. Their two owners, `0x20811867707eb9f2c8a1b2bb8bae6ce3f9befbdd` and `0xc98b5ef1ab3587e2c53013c822252578b9a056e2`, trade wstETH between Monad and Ethereum with at least four more plain accounts (`0x044808e42653140d3574b86a570c2757655eb656`, `0x713ab45c66256a6ae725de83f6dddf840ca31983`, `0xeeaee01cdfcae33c4accbfe240e43f23cd05551a`, `0x0fb06bdfdd8bae9eca1b647e657a9522c8c0e906`). The owners sent three of these money on Monad and got wstETH back on Ethereum. Counted as outsiders, those accounts bring the owners' share to 88%, 47%, 0%, 75%, 54% and 82% at the lowest count.

## Limits

The public services named here are not archives of record, and can change. Blocks on the other chains were read on the dates above. A sender is tied to an owner only by his address or by a payment; nothing here says who a person is.
