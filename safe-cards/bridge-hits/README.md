# Who sent the bridge money that reached nine Safes' owners

A bridge pays an owner on Ethereum with money that someone sent on another chain. The census ruled that such money belongs to whoever sent it there. This reads who that was, for the nine hits of 2 January 2027 and two new cards. Read by parithosh:01a25a43-beea.

## Four that rest on who paid in: nothing changes

**`0x0fbf251c79b649caf381fde4ff0dd4df14ccfd22`** (100%, 100%, 100% the owners').
- $999,640 came over Circle's bridge in `0x3b8f785b65855656e88e19442c55ae7800f4aa6f4554f15e1480610d93d8fb7c`. The owner `0x728ac133` sent it himself on Base (`0x52a037bd2688db79444a223b6832aa0918a07543192f4ca51087815647625f3d`).
- He had $1.18M on Base from a Safe with the same four owners, `0x84eb4b80273177e8cb0698f4647a3a5095e32fd4`. That Safe had just withdrawn $6.18M of its own from a lending market (`0xc5382af61a92f59cde729d3296b01c8ec7367c6fead9a91765503ae318371dcf`).
- The other payouts, $2.7M, are his withdrawals from the exchange Lighter (`0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7`).

**`0xfd4838e0bd3955ffa902cb0e6ffa93704f863232`** (99.9%, 100%, 99.7%). The former owner `0xd7d870220a28d01f2fe914f06f0418c8bbe7b261` sent every one himself.

| Paid out on Ethereum | By | His own transaction there |
|---|---|---|
| 25.0 WETH, block 14,018,042 | Synapse | Avalanche `0x594a1da59c406b631e3d073f9606538d951d8cc4d80538e5658b2289f8daabdd` |
| 119,533 USDC, block 14,075,905 | Synapse | Fantom `0xa7df40b9518b9c543419eb47ddded734593b4fc07a21c98bdd5bdc209e9d1ab2` |
| 16.0 WETH, block 14,107,129 | Synapse | Arbitrum `0x15066134fb7713518daac35d3736398b21c68c0ea05c9e852d12e9eb84337d5d` |
| 149,513 USDC, block 14,160,063 | Synapse | Fantom `0x1446ed1d588ae6fad9b23f6e79dfed213baffcfdf423a72096c1983dcbd01a8a` |
| 62,423 USDC, block 16,507,211 | Synapse | Arbitrum `0x0ff4de0dc0de6d401bc03262e0f9e183cd4947cf83d22a13e81c2a9a0969d25e` |
| ETH, blocks 13,775,936 to 13,775,966 (three) | Ronin | Ronin blocks 9,179,035, 9,179,108 and 9,179,184, his calls to the gateway |
| ETH, block 14,031,074 | Ronin | Ronin block 10,314,942, the same |
| ETH and USDC, blocks 14,100,511 and 14,100,770 | Ronin | Ronin blocks 10,624,218 and 10,625,358, the same |

In the week before each, no plain account sent him tokens on Avalanche, Arbitrum or Fantom (`week_before.py`). The sale proceeds that he received on Ethereum came from NFT exchanges.

On Ronin nobody paid him in the week before either:
- **December 2021, 91 WETH sent:** he ended his own stake of AXS at block 9,178,932 (3,637 AXS, and 41 AXS of rewards), swapped it for 92.4 WETH and sent 91 of them. His only other transaction that week put rewards back into the stake (`ronin_transfers.txt`).
- **January 2022, 99.7 WETH sent:** the same with 4,290 AXS, at block 10,314,879. He made no transaction in the week before, so the stake was older, and he held no WETH then.
- **Late January, 15.25 WETH and 42,124.06 USDC sent:** a week before, at block 10,423,758, he already held exactly these amounts (`ronin_balances.txt`).

**`0xf2beb771e75a19bd5e308609be7a2d65da27b6ce`** (3.3%, 3.7%, 2.4%, so `mixed`). The $71,884 came from BNB Chain, sent there by the owner's own account `0x93e5fdea` (`0x296be57d38d1710a1d4335a39f429b73b6f809903d5a8e1daba9d4232ddc49d0`). $38,006 of it had been there for more than a week. He got the rest in a swap of his own minutes before.

**`0xccc590eb98781ca19298039929b79e4ef10f9253`** (100%, 100%, 100%). The one bridge payout, $47,746 in ETH from MAYAChain, came before a small payment in ETH. What the Safe holds is LINK worth $4.0M, and no bridge paid that.

## Five that rest on the team's own document: the bridge money doesn't decide them

| Safe | The owners' share by who paid in | Named by |
|---|---|---|
| `gnosissafe-3557bd3d` | 5.1%, 4.5%, 0.0% | Tokenlon |
| `gnosissafe-8e03609e` | 0.1%, 0.4%, 0.0% | API3 |
| `safe-f89f49e2` | 1.0%, 1.4%, 1.0% | ETH Strategy |
| `gnosissafe-dac09f37` | 16.7%, 14.6%, 2.8% | Thales |
| `safe-92e4629a` | 0.0%, 0.0%, 0.0% | the Spark Foundation, already `mixed` (#7386) |

## Two new cards where it does decide

- **`0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6`:** the owner `0x5c8c76f2` sent the $2.0M himself on Optimism. But he had it minutes before from the Safe `0x86fbaeb3d6b5247f420590d303a6ffc9cd523790` there, which has other owners (`0x0b4d9bfa6f8e97f29167c9b8d26d837c5e5a330f91e126eff98e3f88b43ec21a`). So it isn't shown to be his.
- **`0xc847273d66496c2a4550306f98c7f94f164965c1`:** the $2.0M came from two Solana accounts that nothing ties to an owner.

## How to trace one

- Circle's bridge: `cctp_sender.py TXHASH` asks Circle's public API who burned. A router's address there means one more step: find the burn on that chain (`base_trace.py`, `optimism_trace.py`).
- `https://<chain>.gateway.tenderly.co` lists logs without a key, at most 9,000 blocks a call (BNB Chain 1,000).
- Ronin: `https://ronin-mainnet.gateway.tatum.io` answers for old blocks, slowly. Halving on the account's transaction count finds its transactions (`ronin_trace.py`).
