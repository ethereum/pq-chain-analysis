# Contracts that are the withdrawal address of validators

The withdrawal address of a validator can order it to exit (EIP-7002) or to merge into another validator (EIP-7251), without the validator's own key. Whoever forges the keys of a wallet that is such an address reaches the staked ETH.

- `validators/`: every validator of 591 of these contracts: the twelve multisig wallets of the study that were a withdrawal address when we looked, and all others in `contracts.tsv` except Lido's vault and the accounts with an EIP-7702 delegation. One file per contract, named by the first 8 digits of its address, with index, public key, credentials, balance, status and epochs. Read at epoch 499,359, slot 15,979,488, state root 0x2f2fad061f610da6cc20d0c6aa7e5dea3ae8419b6f9cab85fae02665b1e79a22. The block before it has root 0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d, which the beacon roots contract returns at block 26,738,500. Source: ethPandaOps' tables, no Merkle proof.
- `All.t.sol`, `OldRun.sol`, `exits-51b4096d.py`, `exits-all.txt`: every active validator of the twelve ordered to exit with test keys, the requests read back 16 a block, then the wallet's ETH and the stake sent to the attacker. The stake's arrival is set by hand, because a fork has no beacon chain. One validator of `8306300f` had been active for fewer than 256 epochs and is left out. `51b4096d` needs an order from three owners for each validator, so its 6,580 orders ran as read-only calls of 100 validators each, every call from the state of the block.
- `contracts.tsv`: all 617 addresses with code among the 5,444 withdrawal addresses with at least 300 ETH, with the validator count, the ETH, how many have 0x02 credentials, and the code's size and hash. Epoch 499,359, which is block 26,738,500. A size of 23 bytes is an account with an EIP-7702 delegation. The query is below.
- `Exit.t.sol`, `Move.t.sol`, `output.txt`: seven multisig wallets of the study, each with one of its real validators. Test keys sign, the wallet calls the system contract with the fee, and the call the beacon chain makes at the end of a block returns the request with the wallet as its source. The target of the merge is a real 0x02 validator of another wallet. The beacon chain's part isn't run.

## What the consensus spec says (consensus-specs fcc2faa, Electra)

`process_consolidation_request` checks the source's withdrawal address and never the target's. The target needs 0x02 credentials and must be active and not exiting. The source must have 0x01 or 0x02 credentials, be active for at least 256 epochs, not be exiting, and have no pending partial withdrawal.

`process_pending_consolidations` moves the source's effective balance to the target. What the source holds above that stays with it and goes to its own withdrawal address. The target's balance has no cap: once its effective balance is 2,048 ETH, everything above is paid out to the target's withdrawal address (`is_partially_withdrawable_validator`). So one target is enough. A slashed source is skipped.

Nothing in the spec undoes an exit or a merge once the beacon chain has accepted it. Both set the exit epoch of the validator, and a validator with an exit epoch refuses every later order. So the wait gives the owners no defence. They could only act first: with an exit or merge order of their own, or, for a validator with 0x02 credentials, with a partial withdrawal still pending. The attacker holds the same keys and can do the same.

## How long it takes

44.20M ETH is active, so the churn is 674 ETH an epoch: 256 for exits, 418 for merges. A block carries at most 2 merge requests or 16 exit requests. The fee grows when more than 1 merge or 2 exits a block are asked for, so at the lowest fee the 5,894 orders of the largest Safe take 2,941 blocks, about 10 hours.

The exits already scheduled fill 674 ETH an epoch until about epoch 503,240, then about 256 until 503,781. I read that as a merge queue of about 17 days and an exit queue of about 20 days. The last request of the largest wallet (188,645 ETH not yet exiting) would then be done after about 20 days by merging (17.3 days of queue, 2.0 for its own ETH, 1.1 of fixed delay) and 24 days by exiting. An exited validator is then paid by the sweep, 16 payments a block. With about 670,000 validators that have a balance, one round takes up to about six days.

## Query

ClickHouse, `default`, mainnet: `canonical_beacon_validators` (balance and status at epoch 499359, without `withdrawal_done` and `pending_initialized`) joined by `index` to the latest row of `canonical_beacon_validators_withdrawal_credentials` whose credentials don't start with 0x00, summed by the last 40 characters of the credentials, 300 ETH and more.

## The same test in one read-only call

`one_call.py` builds an `eth_call` that needs no fork. A 77-byte helper is placed at the system address `0xffff…fffe`. It empties the request queue, makes the wallet's call, and empties the queue again, as the beacon chain does at the end of a block. The answer is the request itself: the wallet's address, the validator's key and, for a merge, the target's key.

The owners' approvals are set by a state override, `approvedHashes` for a Safe and `confirmations` for an old MultiSigWallet. With one approval fewer a Safe reverts, and an old MultiSigWallet returns an empty answer. `ask(safe, address, block, 'exit' or 'merge', key, owners, how many approve)` returns the `data` and the `override` for a `call` check.

`safes_call.py` ran both requests for every Safe in the list that has no card, with `SysH.sol` as the helper.

## Safes and old multisigs without a card

`wallets.tsv`: the 133 Safes and old multisigs with 300 ETH or more in validators that had no card on 2026-12-31, except twelve that another session files. For each: what it needs, and how it was tested. Exactly the threshold of approvals orders an exit and a merge, and one fewer is refused, each with one of the wallet's real validators and at block 26,738,500 or later. Two exceptions: `0x3262f13a` orders only the merge, and `0x4e4f73f5` needs one key and 28 days. The approvals are written into the wallet's storage or sent from the owners' addresses, which stands for forged signatures.

`deposits.tsv`: who sent the transactions that deposited stake with one of these wallets as the withdrawal address, up to block 26,738,500, from the deposit contract's logs (Xatu, `canonical_execution_logs` and `canonical_execution_transaction`, each log counted once: the table repeats rows, and a first version of this file counted some deposits twice). Ten wallets have none, because their validators got the address later. The sender isn't always who paid.

`paid.tsv`: who paid those deposits. In each deposit transaction the ETH every account sent is set against what it received (Xatu, `canonical_execution_traces`); an account that is left more than 0.5 ETH short paid. `who` says whether that is the wallet, one of its owners or another account. Four Safes (`0x0a152c95`, `0x55c62e88`, `0xa178e527`, `0xea855371`) staked 590 ETH through P2P's contract `0x23be839a`, which takes the ETH in one transaction and stakes it in a later one; there the row names the Safe that put it in. `who-paid.md` follows the ETH one step further back for the 25 whose card named the owners.

Twelve Safes let a recovery key queue any order in a Zodiac Delay module, which runs after 28 to 180 days unless the owners skip it. Two of those keys have sent transactions, so their public keys are known: `recovery_key.py` runs those Safes, `0x4e71be21` and `0x1f957b44`, and the one key orders the exit and the merge after 56 days. The other ten keys had never sent a transaction at block 26,738,500.

## Who owns the 563 EigenPods

`eigenpod-owners.tsv` has each pod's owner (`podOwner()`) at block 26,740,000, the size of the owner's code, and the beacon or implementation in its EIP-1967 slots. `eigenpod_owners.py` reads them. Shares are of the 2,030,417 ETH staked at epoch 499,359.

| Owner | Pods | ETH | Share | How it was named |
|---|--:|--:|--:|---|
| ether.fi | 258 | 1,751,426 | 86.26% | every owner takes its code from beacon `0x3c55986c`, which names the verified `EtherFiNode` `0x73df4a00` |
| Kelp | 4 | 143,336 | 7.06% | every owner runs the verified `NodeDelegator` `0xa86f7554`; its config names rsETH |
| Plain accounts | 281 | 96,993 | 4.78% | no code, or an EIP-7702 delegation; the largest has 19,172 ETH, 0.94% |
| Swell | 6 | 10,820 | 0.53% | verified `StakerProxy` `0x0790a0f0` |
| Bedrock | 1 | 10,050 | 0.49% | verified `Restaking` `0x1e4d0a96` |
| Puffer | 4 | 7,841 | 0.39% | verified `PufferModule` `0x181cdaf6` |
| Not named | 9 | 9,951 | 0.49% | one `RestakingPod` with 9,537 ETH, and eight small ones |

ether.fi's nodes hand their ETH to its pool `0x308861a4`. The pool counts 2,341,870 ETH staked at the block, more than these pods hold, and all of it backs eETH, whose holders can ask for their ETH back. Kelp mints rsETH for a deposit and pays it back the same way.

## The deposits behind today's stake

`stake-today.tsv`: for seven wallets, every deposit of a validator that is still staked at block 26,738,500, or that was merged into one. Found by validator key, so it also has deposits that didn't name the wallet, and leaves out validators that have exited. `paid_by` is the wallet when the deposit was its own transaction, otherwise the sender. Read from the deposit contract's logs on an archive node. `deposits.tsv` and `paid.tsv` list only deposits that named the wallet, those of exited validators included.
