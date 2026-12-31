# Pools whose contract is the withdrawal address

Reads at block 26,740,000 unless another is named. Stake at epoch 499,359 (block 26,738,500), from the query in README.md.

## EigenPods

563 pods have validators: 2,030,417 ETH, in 32,648 validators, of which 1,997,463 is active and not yet exiting (epoch 499,359). `eigenpods.tsv` lists each with its validators, balance and EIP-1967 beacon slot, read at block 26,740,000: **all 563 name the beacon `0x5a2a4f2f3c18f09179b6703e63d9edd165909073`**. A pod can't change that. Its own code (846 bytes) only reads the slot and forwards the call, and the code it runs, `0x706b6196bff23d4294e2fc5d59e4757b277a981a`, holds neither the slot's number nor a DELEGATECALL. For every pod the EigenPodManager `0x91e677b0…` ever deployed (34,742), the creation code contains the beacon's address too (Xatu, `canonical_execution_contracts.init_code`, blocks 16,800,000 to 26,738,500).

The beacon's owner is the Safe `0x369e6f59` (1 of 2). Its two owners:

- the timelock `0xc06fd4f8` (ten days), which the Safe `0x461854d8` (3 of 5) orders and runs;
- the Safe `0xfea47018` (9 of 13), with no wait.

`eigenpods.py`, output in `eigenpods-output.txt`, on a fork of block 26,740,000:

- Before: a pod refuses a stranger's exit request.
- Three keys order new code for the beacon. Two are refused. Run at once, the order fails; after ten days the same three keys run it.
- Nine keys do the same at once. Eight are refused.
- Then a stranger makes the pod `0xfc1dc93c` ask for the exit of its validator 1958581, and for its merge into another pubkey. Both system contracts log the request with the pod as the source. The two are tested one after the other in the same run.
- ETH that reaches the pod is sent on to the attacker. 32 ETH is added by hand, because the beacon chain's part isn't run.

EigenLayer's own withdrawal delay doesn't slow the attacker: it lives in code that the new code replaces, and the pod pays out directly. A merge never brings the ETH to the pod.

Who can stop it in the ten days: the Safe `0xbe1685c8` (3 of 6) can cancel the order, and the 9-of-13 Safe can act first. Their owners sign with ECDSA keys too. Against the nine keys nothing waits.

### How long the stake takes to leave

Neither route is one move. README.md reads the churn at that block as 256 ETH an epoch for exits and 418 for merges, after queues of about 20 and 17 days that already exist. At those rates 1,997,463 active ETH needs about 35 days to exit alone, 21 days to merge alone, or 13 days when both are used, each on top of the queue. So the last ETH leaves about a month after the switch at the earliest. The requests themselves fit in days: 31,658 active validators at two merges a block are about 2.2 days, or half that when half of them exit.

What can be done in that time:

- A request the beacon chain has accepted can't be taken back by anyone.
- The pods' code can be switched back while the real owners still hold their keys: the same Safes own the beacon. An attacker with the keys can switch it again, or first replace the owners of those Safes. A switch back saves the ETH that still arrives in pods, and it stops new requests.
- A pod owner can exit its validators before the attacker's request, with the validators' own keys. A validator that is already exiting can't be merged. Its ETH still arrives in the pod, so it is safe only if the code is honest again by then. In the ten days of the timelock, an exit alone doesn't get ahead: the queue is longer than that.

## Other pools

`pools.py`, output in `pools-output.txt`; `swise.py`, output in `stakewise-output.txt`. Fork of block 26,740,000. For each: one key fewer is refused, then the exit and the merge are requested with a real validator of the contract, and ETH that arrives is sent on.

| Contract | ETH | Keys | Wait | How |
|---|---|---|---|---|
| `0x6be457e0` (owner's name not established) | 546,607 | 6: the Safe `0x2bb6304c` needs both its owners, a 3-of-5 and a 3-of-7 Safe | none | new code through the proxy admin |
| `0x3a11dfc1` and `0x116ba62f` (Kiln) | 305,737 | 3 of the Safe `0x418c1f1f` | none | new code in the hatcher `0x066b6c3f` |
| StakeWise vaults of version 5 (18 of the 21) | 254,128 | 7: six of StakeWise's eleven oracles and the vault's manager, a plain account in the 13 vaults checked | none | `consolidateValidators` accepts any target the oracles sign. An exit through the same manager only brings the ETH to the vault |
| `0x0afd8186` (Liquid Collective) | 241,325 | 4 of 7, Safe `0x8ee3fc0b` | none | new code; the Safe is the proxy's admin itself |
| `0xd4e11c28` (mETH) | 219,678 | 6 of 14, Safe `0x4e59e778` | 3 days | new code through a timelock |
| `0x39338706` (ether.fi node) | 57,134 | 6 of 10, Safe `0xcdd57d11` | 10 days | new code for all nodes through a timelock |
| `0xb3d9cf8e` (Swell) | 10,466 | 4 of 7, Safe `0x20fdf475` | 7 days | new code through a timelock |
| `0x67428de0` (Ankr) | 8,035 | 3 of 5, Safe `0xa3464e1b` | none | new code through the proxy admin |

The StakeWise run covers one vault, `0xac0f906e`. The manager's call is sent from its own address, which stands for a forged signature or transaction; the oracles' signatures are real signatures of test keys that the Keeper's owner added on the fork. 

### StakeWise's three older vaults (46,506 ETH)

`swise2.py`, output in `stakewise-older-output.txt`, fork of block 26,740,000. These vaults have no merge function. A vault's admin can install only the next version of its own kind, and only one listed in StakeWise's registry `0x3a0008a5` (42 listed).

| Vault | Staked ETH | Version | Admin | Keys that take the stake |
|---|--:|---|---|---|
| `0xb266274f` | 24,515 | 3 | Safe `0x9ce3027b`, 1 of 2 | 7: one owner of the admin Safe and six oracles. The admin installs versions 4 and 5 and names itself manager |
| `0x4425bb38` | 2,336 | 1 | plain account `0x387a407a` | 7: the admin and six oracles, through versions 2 to 5 |
| `0x4fef9d74` (MetaMask's) | 19,655 | 1 | Safe `0xfd8100aa`, 3 of 5 | none directly: all 42 listed versions are refused, so an upgrade needs a StakeWise vote. ETH its validators send back falls to six oracles, by the forged rewards root of its own card |

The 42 versions come from the registry's `VaultImplAdded` logs. The run merges the last validator each vault registered; whether that one is still active wasn't read.

### A validator key somebody else registered first

`keeper_deposit.py`, output in `keeper-deposit-output.txt`, fork of block 26,740,000. Six oracle signatures also approve a new validator. The vault then deposits its unstaked ETH to that validator's key, with its own withdrawal address in the deposit. The beacon chain keeps the withdrawal address of the first valid deposit for a key and ignores later ones. So an attacker first deposits 1 ETH on his own key with his own address, then has the vault stake on it.

| Vault | Keys | Who sends the call | Result |
|---|---|---|---|
| `0x4c09bc47`, version 5 | 7: six oracles and the vault's manager, a plain account | the manager, or anyone with its signature (the run has the manager send) | 54.6 ETH, all it could stake |
| `0xac0f906e`, version 5 | 7, the same | the same | 2,048 ETH, after 4,000 ETH were put on the vault as if validators had sent them back |
| `0x4fef9d74` (MetaMask's), version 1 | 8: six oracles and two of the four owners of its keys manager `0x9e83c6bf` | anyone, once the keys manager has listed the key | 32 ETH a call; three calls made |

- Refused: five oracles; six oracles without the manager; an approval signed before the attacker's deposit. The last is the check of the deposit root. It guards honest oracles, but forged ones sign the root that includes the attacker's deposit.
- The beacon chain's part was run with the consensus spec's own code (v1.7.5, Fulu, the fork live at that block), fed with the deposit contract's logs in their order. All three keys keep the attacker's withdrawal address. With an address of the older kind (`0x01`), what exceeds 32 ETH is paid to him without an exit. The state in that run holds 64 made-up validators, so it shows the rule and not the waiting time.
- Unstaked ETH that the vaults can deposit at that block: 39,418, of which 39,326 in MetaMask's vault (`stakewise-unstaked.txt`, 21 vaults). A version 5 vault's manager can also order its validators to exit, so its staked ETH can come back and go the same way.

#### The same route at Lido, Mantle and Everstake

`lido_dep.py`, `mantle_dep.py`, `ever_dep.py` (with `dep_lib.py`), outputs in `first-deposit-*-output.txt`. The beacon chain's part again by the consensus spec's code.

| Pool | Keys | Result on the fork |
|---|---|---|
| Lido, deposit module `0x39bb5d49` | 4 of 6 guardians' delegates, plus the validator key of the next key in an operator's queue | At block 26,737,860 Lido had 256 ETH free for validators. A stranger's one call with four signatures staked on 7 keys, and 32 ETH went to the attacker's. Three signatures, and four made before the attacker's deposit, were refused; so was a second call in the next block |
| Mantle, staking contract `0xe3cbd06d` | 2: the allocator's and the initiator's account | At block 26,740,000 all 107 lots of 32 ETH that fit into the free 3,438 ETH went to the attacker's keys, in three calls |
| Everstake, pool `0xd523794c` | 1: the governor's account | At block 26,556,700 the governor put the attacker's key first in line, and a user's stake of 32 ETH went to it |

- **Lido.** Six contracts are the guardians; each accepts the signature of its delegate, a plain account. The run swaps four delegates for test keys. It also swaps the next key in the queue of module 3 for a test key, because a real one's secret isn't known. That stands for a validator key recovered from its public key, which the operator has listed on chain. An operator could also list a key of his own; that wasn't run. One module takes at most 150 keys a call (30 in module 3), and after a deposit every module waits 25 blocks or more, in which any one guardian can pause deposits. How much was free on nine blocks from 25,300,000 to 26,737,860: 0 to 256 ETH.
- **Everstake.** On block 26,740,000 new stake first pays people who wait to withdraw, so no deposit follows: stakes of up to 32,768 ETH led to none. The run is on the older block for that reason. The pool last made a deposit in block 26,556,762.

#### Seven more pools, and where the validator's own key is enough

`bls_dep.py NAME` with `bls_lib.py`; outputs in `first-deposit-*-output.txt`. Pools that list validator keys on chain before they stake on them show an attacker the public key. A quantum computer gets the secret from it, so he can register that key first, with his own withdrawal address. In the runs the next key in line is swapped in storage for a test key, which stands for its recovered secret.

| Pool | Who can have the pool stake on the key | Checks the withdrawal address first | Result |
|---|---|---|---|
| Frax `0xbafa44ef` | anyone | no | a stranger's call stakes 32 ETH on the attacker's key. 194 keys in line; 98% of what comes in is kept back, 0.6 ETH was free |
| Everstake `0xd523794c` | any user, by staking | no | a user's 32 ETH go to it (block 26,556,700; at 26,740,000 new stake first pays withdrawals) |
| Kiln, older contract `0xdc71affc` | any user, by staking | no | a user's 32 ETH go to it (block 26,094,030). Its admin stopped deposits in block 26,094,035 |
| Kiln, newer factories `0xc63d9f00`, `0x2d5e65ff` | anyone, through the pool `0x00a0be1b` or `0x8eea6cc0` | no | a stranger sends the pool's own next transaction; 32 ETH go to it (blocks 26,736,093 and 26,650,090). Open at 26,740,000 too: 469 and 67 keys in line for the two pools, which held 58.8 and 56.6 ETH. That ETH can be staked once the pool's next report sets it aside; none was set aside at that block |
| Liquid Collective `0x8c1bed5b` | its keeper, a plain account | no | 32 ETH, with the keeper's key forged (block 26,736,021) |
| ether.fi `0x308861a4` | an account with the approval role, one of them plain | that account is trusted to | 1 and then 31 ETH, with that key forged |
| Stader `0xf64bae65` | two of three trusted nodes, all plain accounts | those nodes are trusted to | 1 and then 31 ETH, with two nodes and one approved operator forged. Its open registry is paused. 495.6 ETH free |

Not run:

- **Swell** `0xb3d9cf8e`: only a bot role can stake, and nothing checks the withdrawal address. At the block it can't stake: 116.5 ETH are there, 540.3 ETH are asked back, and no operator has a key in line.
- **Ankr** `0x67428de0`: only the owner stakes, the Safe `0xa3464e1b` (three signatures). The same three keys can replace the contract's code, which that Safe's card covers.
- **Origin** `0x25e1d468`: puts 1 ETH first and asks for a proof of the withdrawal address before the rest.
- **Kiln, older contract** `0x1e68238c`: no key in line at the block.

## Lido: no route for forged keys found

`0xb9d79348…`, 9,610,457 ETH. Read from the verified source of the implementation `0xfb4521bd…` and of the gateway `0x17be9793…`.

- `addWithdrawalRequests` takes only the triggerable withdrawals gateway `0xdc00116a…`. The exited ETH stays in the vault, and `withdrawWithdrawals` pays only the Lido contract.
- `addConsolidationRequests` takes only the consolidation gateway `0x17be9793…`. That gateway checks a proof that each target validator has Lido's own withdrawal credentials (`_validatePubKeyWCProof`), so a merge can't leave Lido.
- The proxy's admin, and the admin of the gateway's roles, is Lido's Agent `0x3e40d73e…`, which acts on a vote.
- Not read: who holds the gateways' request roles further up, and whether a forged request could cost Lido something by exiting validators.
