# Vaults that pay out on two signatures, and the other custodians of the same deployer

State at block 26,734,000 unless another block is given. All contracts here are unverified; they were read from the bytecode and run. One account, `0x4c2f150fc90fed3d8281114c2349f1906cde5346`, deployed them.

| | Older vaults | Newer vaults |
|---|---|---|
| Custodian | `0x9f42a800c80c18646a9e9e475e6451196e16888e` | `0x635c7e2de558a04a33525a9489045a7245281db7` |
| Vaults that answer to it | 455 | 4,570 |
| ETH they hold | 2,093.80 | 386,597.29 |
| Priced tokens they hold | $34,105 | $47,997,923 |
| Together, at $1,581.99 per ETH | $3,346,483 | $659,590,966 |
| Largest | `0xeb4d872069a0f97e631df36dc58d8274038c0bc5`, 786.96 ETH | `0xafcd96e580138cfa2332c632e66308eacd45c5da`, 275,262.90 ETH |
| Signers | three fixed, two must sign | the same three, two must sign |
| Can the custodian be replaced? | no | yes, on the signers' own signatures |

## How the vaults were found

- **Older vaults:** the deployer created 71,017 nonces' worth of transactions; 454 of its contracts have one code (3,517 bytes, hash `0xe187f9d7…5cfa`). `custodian()` on every contract it created returns `0x9f42a800` for 455. Xatu's storage history gives the same 455 addresses that ever stored that custodian. 54 hold ETH. The balances were read on the node.
- **Newer vaults:** two factories log every vault they make (event `0xb79ffe54…`): 743 from `0x33d58757b58177d1c3f345a347f5250ae83c559c` (clones of `0xe0744ac96781a64b96664030727c4e6448387f91`) and 3,827 from `0xd1d1f534d54f66a6d4c8a2267feb5b391ae30fdd` (clones of `0xaa1c1b3bbbb59930a4e88f87345b8c513cc56fa6`). [`vaults-635c7e2d.tsv`](vaults-635c7e2d.tsv) lists all 4,570 with their ETH.

## What the newer vaults hold

Every amount was read on the node, for all 4,570 vaults. [`sum_vaults.py`](sum_vaults.py) repeats it for ETH or any token.

- **ETH:** 386,597.29 in 1,519 vaults. 287 vaults hold 5 ETH or more, together 385,991.45.
- **Priced tokens** (the list in `tools/tokens.json`): $47,997,923. LINK is $35.2 million of it, USDC $6.6 million, USDT $2.0 million, SKY $2.0 million and SHIB $1.6 million.
- **Other tokens, without a value:** 13,504,688 GUSD (41% of its supply), 3.12 trillion PEPE, 36,007 QNT, 30.0 million POL, 852,045 RNDR, 31.2 million FTM, 10.0 million REN, 34.7 million ALI and more. [`tokens-635c7e2d.tsv`](tokens-635c7e2d.tsv) has every token that a vault has paid out more than once. Other tokens that the vaults received aren't counted.

## Who can take money out of a vault

Both kinds have three functions that pay out: `0x2c8ef841` (ETH), `0xbab8965d` (ERC-20) and one for NFTs (`0x5aa79b6b` or `0x48ddfbd5`). Each takes calls from the custodian only. Anyone may enter a request in a vault (`0x526327f2` for ETH). There is no owner, no other exit and no upgrade.

- An older vault keeps its custodian in storage, and none of its functions changes it.
- A newer vault asks `0xd934830d99c68d2f38b2cb4a0f255f463832b023` for its custodian. That contract changes it with `confirmCustodianChange`, which only the present custodian may call. It moved from `0x9f42a800` to `0x635c7e2d` in block 16,530,012.

## Fork runs

Anvil fork at block 26,734,000. Two test keys take the place of two signers in the custodian's list; that stands for two forged signer keys. A stranger's account sends every transaction.

| Step | Custodian 0x9f42a800, largest older vault | Custodian 0x635c7e2d, largest newer vault |
|---|---|---|
| The stranger asks the vault for ETH to an address of his | 700 ETH, accepted | 275,000 ETH, accepted |
| He enters the request at the custodian with a stake of 1 ETH | accepted | accepted |
| He completes it with the test keys while the real signers are listed | refused | refused, `invalid sig1` |
| With the test keys listed, at once | nothing is paid: the time lock runs | the same |
| After three days | **700 ETH paid** | **275,000 ETH paid** |
| With one key used twice | refused | refused, `duplicate sig` |

**The same signatures can also replace the newer vaults' custodian.** The stranger entered a change to a new address at `0xd934830d`, and the custodian completed it on the two test keys after three days. The newer vaults then took calls from the new address and refused the old custodian.

## Whose vaults these are

**Gemini's, by what the deployer made.** The account `0x4c2f150f…` created the Gemini dollar (`0x056fd409e1d7a124bd7017459dfea2f387b6d5cd`, its transaction 106), the custodian `0x9f42a800` (120) and `0xd934830d` (1246), which names the newer vaults' custodian. The verified `Custodian.sol` of the Gemini dollar's first custodians names Gemini Trust Company as its author; it has the same requests, time locks and two-of-N signatures.

- DefiLlama's list of Gemini's wallets has the largest vault, `0xafcd96e5…` ([file at a commit](https://github.com/DefiLlama/DefiLlama-Adapters/blob/344ae8c0762e4d3c4d900855ba1bab55f8d1e690/projects/gemini/index.js)).
- The account that most vault payouts go to, `0xf51710015536957a01f32558402902a2d9c35d82`, runs Gemini's sweeper contract `0x5f65f7b6…` and has paid 4,812 accounts since block 26,000,000.
- **What this doesn't show:** how much belongs to customers and how much to Gemini. Its trust page says customers' digital assets are kept apart from its own, without naming addresses.

## The signers of the vaults

- `0x7f669bfc0e8e58d7725428974e5d96d1aee59969`, `0xcf81afebda49f2be906efe9fb79da324ec8bf713` and `0x2bdb56ed15daa309036865f9972013ebe76c6c57`.
- **They sign often.** `completeUnlock` ran 896 times on `0x635c7e2d` between blocks 26,000,000 and 26,734,000, last in block 26,731,809. The three latest calls I decoded were signed by the first two.
- **I found no other power.** None has ever sent a transaction. Their addresses stand in the creation code of these two custodians and of no other contract, in no event topic, and in no storage slot of their own. A mapping keyed by a signer would not show in that search.

## The other custodians of the same deployer

All need two signatures from a fixed set, and nothing changes a set. `0x8fe2f09f` and `0xa9466e8d` run the same code as `0x9f42a800`.

| Custodian | Signers | What it controls | State |
|---|---|---|---|
| `0x8fe2f09f3684284e15822285d444c13d2cb99210` | 2 of 3 | `0x5f65f7b609678448494de4c87521cdf6cef1e932`, Gemini's sweeper: it collects deposits and pays withdrawals, about 29,000 transactions since block 26,000,000. It holds $2,544,038 of priced tokens and 1,264,007 GUSD. Also an unused vault, `0xb068656a…` | **In use** |
| `0x2d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1` | the same three as `0x8fe2f09f` | The print limiter of wrapped Filecoin (eFIL): it raises the ceiling and confirms new tokens. Also a second sweeper and a vault, both empty | eFIL has a supply of 18,725.66 |
| `0xb036b9d22173e39b59d564484415b33c250e6591` | 2 of 6 | eFIL's proxy and store: it installs a new implementation. Also an empty vault | never used |
| `0xa9466e8d44152423000596c443a09da812fd524b` | the same six as `0xb036b9d2` | One empty vault, `0x8ff42e5fe6333ded7240748b9fdbc327548efab7` | Never used: no request, no event, no balance |
| `0x1789cca7…`, `0x9a7b5f6e…` | 2 of 3, 2 of 6 | The Gemini dollar's first custodians, retired | both have cards |

The Gemini dollar itself answers to a plain account now, `0x39dc6ed3e8d762f69a84aacbd31c4ee872b0699c`.

**Fork runs**, at block 26,734,000, with two test keys in the signers' places. A stranger sends every transaction. With the real signers listed, or with one key used twice, each last step is refused.

| Custodian | What the stranger does | Result |
|---|---|---|
| `0x8fe2f09f` | Asks the sweeper to authorize his account, enters that at the custodian with 1 ETH, and completes it after 24 hours | He is authorized. He then takes all 1,264,007.28 GUSD, 219.18 XAUt and 2,828,665.25 CRV |
| `0xb036b9d2` | Proposes a new eFIL implementation, completes it after seven days | The token runs the address he chose |
| `0x2d84c094` | Requests 1,000,000 eFIL, completes it after 24 hours | They are minted to him |

Read by parithosh:01a25a43-beea on 2026-12-29.
