# Vaults that pay out on two signatures: custodians 0x9f42a800 and 0x635c7e2d

State at block 26,734,000 unless another block is given. All contracts here are unverified; they were read from the bytecode and run. One account, `0x4c2f150fc90fed3d8281114c2349f1906cde5346`, deployed them.

| | Older vaults | Newer vaults |
|---|---|---|
| Custodian | `0x9f42a800c80c18646a9e9e475e6451196e16888e` | `0x635c7e2de558a04a33525a9489045a7245281db7` |
| Vaults that answer to it | 455 | 4,570 |
| ETH they hold | 2,093.80 | about 386,596 |
| Largest | `0xeb4d872069a0f97e631df36dc58d8274038c0bc5`, 786.96 ETH | `0xafcd96e580138cfa2332c632e66308eacd45c5da`, 275,262.90 ETH |
| Signers | three fixed, two must sign | the same three, two must sign |
| Can the custodian be replaced? | no | yes, on the signers' own signatures |

## How the vaults were found

- **Older vaults:** the deployer created 71,017 nonces' worth of transactions; 454 of its contracts have one code (3,517 bytes, hash `0xe187f9d7…5cfa`). `custodian()` on every contract it created returns `0x9f42a800` for 455. Xatu's storage history gives the same 455 addresses that ever stored that custodian. 54 hold ETH. The balances were read on the node.
- **Newer vaults:** 743 clones of `0xe0744ac96781a64b96664030727c4e6448387f91`, made by `0x33d58757b58177d1c3f345a347f5250ae83c559c`, and 3,827 clones of `0xaa1c1b3bbbb59930a4e88f87345b8c513cc56fa6`, made by `0xd1d1f534d54f66a6d4c8a2267feb5b391ae30fdd`. The total is from Xatu's balance history: 1,519 hold ETH, and 287 hold 5 ETH or more, together 385,990 ETH. The twelve largest hold 376,827.31 ETH, read on the node.
- **Other custodians:** the two other contracts with `0x9f42a800`'s code, `0x8fe2f09f3684284e15822285d444c13d2cb99210` and `0xa9466e8d44152423000596c443a09da812fd524b`, are named by two contracts and one contract the deployer created. Those were not read.
- **Tokens** aren't counted. The older vaults also hold priced tokens worth about $34,000.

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

## Where the ETH goes

The four largest older vaults have paid out to about a dozen accounts. One of them, `0xf51710015536957a01f32558402902a2d9c35d82`, has paid 4,812 different accounts in 42,400 transactions since block 26,000,000. Nothing read here says whose money the vaults hold.

Read by parithosh:01a25a43-beea on 2026-12-29.
