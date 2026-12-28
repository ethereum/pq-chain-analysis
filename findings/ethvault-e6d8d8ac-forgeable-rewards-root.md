---
id: ethvault-e6d8d8ac-forgeable-rewards-root
format: 2
title: "StakeWise's EthVault pays exits on a rewards root forged oracle keys can set"
status: confirmed
severity: MEDIUM
justification: "Six forged oracle keys drain it; the vault's admin can upgrade it once a new Keeper exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe6d8d8ac54461b1c5ed15740eee322043f696c08"
  name: "EthVault"
  project: stakewise
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe6d8d8ac54461b1c5ed15740eee322043f696c08#code
  proxy_of: "0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc"
  copies: 44
  family: '0xe6381554eb02cdb8fa2814920f1af952ed1580d43877f357045910fbad0ea20f'
  upgradeable: "yes"
  admin: "0xa54fbd150518b6131e15b1514466d89d08bdd54c"
value:
  usd: 1779526
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the vault to an implementation whose Keeper checks post-quantum oracle signatures, once StakeWise ships one."
evidence_level: executed
checks:
- {"id": "recover", "source": "0x6b5815467da09daa7dc83db21c9239d98bb487b5", "file": "contracts/keeper/KeeperOracles.sol", "line": 99, "has": "currentOracle = ECDSA.recover(data, signatures[startIndex:startIndex + _signatureLength]);", "says": "the Keeper recovers each oracle signature with ECDSA", "for": ["what", "evidence-1"]}
- {"id": "root", "source": "0x6b5815467da09daa7dc83db21c9239d98bb487b5", "file": "contracts/keeper/KeeperRewards.sol", "line": 111, "has": "rewardsRoot = params.rewardsRoot;", "says": "the signed root is the one every vault proves its rewards against", "for": ["what", "notes"]}
- {"id": "quorum", "call": "0x6b5815467da09daa7dc83db21c9239d98bb487b5", "fn": "rewardsMinOracles()(uint256)", "is": 6, "says": "six oracle signatures set a root", "for": ["what", "evidence-1", "justification"]}
- {"id": "oracles", "call": "0x6b5815467da09daa7dc83db21c9239d98bb487b5", "fn": "totalOracles()(uint256)", "is": 11, "says": "the Keeper lists eleven oracles", "for": ["evidence-1"]}
- {"id": "harvest", "source": "0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc", "file": "contracts/vaults/modules/VaultMev.sol", "line": 48, "has": "(totalAssetsDelta, unlockedMevDelta, harvested) = IKeeperRewards(_keeper).harvest(harvestParams);", "says": "the vault takes its gain or loss from the Keeper", "for": ["what", "evidence-2"]}
- {"id": "gain", "source": "0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc", "file": "contracts/vaults/modules/VaultState.sol", "line": 176, "has": "_totalAssets = SafeCast.toUint128(newTotalAssets);", "says": "a gain raises the total its shares are priced on", "for": ["what", "evidence-2"]}
- {"id": "loss", "source": "0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc", "file": "contracts/vaults/modules/VaultState.sol", "line": 166, "has": "_totalAssets = SafeCast.toUint128(newTotalAssets - penalty);", "says": "a loss lowers that total, so shares get cheaper", "for": ["what", "notes"]}
- {"id": "pay", "source": "0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc", "file": "contracts/vaults/modules/VaultEnterExit.sol", "line": 96, "has": "_transferVaultAssets(msg.sender, exitedAssets);", "says": "a claimed exit is paid in the vault's ETH", "for": ["what", "notes"]}
- {"id": "impl", "storage": "0xe6d8d8ac54461b1c5ed15740eee322043f696c08", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000927a83c679a5e1a6435d6bfaef7f20d4db23e2cc", "says": "the vault runs that implementation", "for": ["notes", "evidence-2"]}
- {"id": "keeper-in", "bytecode": "0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc", "has": "6b5815467da09daa7dc83db21c9239d98bb487b5", "says": "the implementation's code names this Keeper", "for": ["notes", "what"]}
- {"id": "upgrade", "source": "0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc", "file": "contracts/vaults/modules/VaultVersion.sol", "line": 33, "has": "function _authorizeUpgrade(address newImplementation) internal view override {", "says": "its admin can upgrade it to a registered implementation", "for": ["justification", "action"]}
- {"id": "admin", "call": "0xe6d8d8ac54461b1c5ed15740eee322043f696c08", "fn": "admin()(address)", "is": "0xa54fbd150518b6131e15b1514466d89d08bdd54c", "says": "the vault's admin", "for": ["admin", "justification", "action"]}
- {"id": "total", "call": "0xe6d8d8ac54461b1c5ed15740eee322043f696c08", "fn": "totalAssets()(uint256)", "is": 58554987759536789476836, "says": "the total its shares are priced on, staked ETH included", "for": ["notes"]}
- {"id": "held", "call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe6d8d8ac54461b1c5ed15740eee322043f696c08"], "is": 1141191532770733891738, "says": "the ETH the vault holds at the block", "for": ["whose", "evidence-3", "notes"]}
- {"id": "author", "source": "0x6b5815467da09daa7dc83db21c9239d98bb487b5", "file": "contracts/keeper/Keeper.sol", "line": 16, "has": "@author StakeWise", "says": "the verified Keeper names StakeWise", "for": ["project"]}
- {"id": "unclaimed", "call": "0xe6d8d8ac54461b1c5ed15740eee322043f696c08", "data": "0x3e1655d3", "is": "0x00000000000000000000000000000000000000000000005bcc7cbe9a599ddbc200000000000000000000000000000000000000000000003d14f1bc756c67d4b600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002065da2e536ee9aae648", "says": "most of that ETH is set aside for earlier exits", "for": ["notes"]}
- {"id": "fork-run", "ref": "https://github.com/ethereum/pq-chain-analysis/blob/d63ab6d067b5513f09dfd70f9d8fc749b5730e58/eth-holders/README.md", "says": "the record of the fork run: 100 ETH in, 114.45 ETH out at once, the rest of the exit queued", "for": ["notes"]}
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Same Keeper path: 6 of 11 ECDSA oracles set the root, vault moves _totalAssets (VaultState 166/176), exits paid in ETH (VaultEnterExit 96); vault holds 1,141.19 ETH, admin upgrades."
  claims: "85792b07ff0790d52fe8f073e1c9a4144d28a1539cc14d435f2b2a46c30f86a1"
- who: "skylenet:T-01a2b5b1-fc98-74b2-99d6-7911234e9663, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 16 checks hold; the pinned fork record shows 114.45 ETH out of 100 ETH in, and unclaimed reads most of the ETH set aside for earlier exits"
  claims: "788866508ba32e5832d506a2a5296d10ebaf152d7e3d27292576a6b5261289ff"
related:
- keeper-6b581546-forgeable-rewards-root
- ethvault-e6d8d8ac-stored-bls-key
---

## What happens

This staking vault prices its shares on rewards that StakeWise's oracles sign. Six forged ECDSA keys can report a false loss, buy shares cheaply, then report the assets back. The attacker's exit takes ETH that belongs to the other stakers.

## Evidence

- The [Keeper](https://etherscan.io/address/0x6b5815467da09daa7dc83db21c9239d98bb487b5#code) recovers each oracle signature with ECDSA and accepts a rewards root signed by six of eleven oracles.
- The [vault](https://etherscan.io/address/0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc#code) adds or subtracts whatever that root reports from the assets its shares are priced on.
- The [vault](https://etherscan.io/address/0xe6d8d8ac54461b1c5ed15740eee322043f696c08) holds 1,141 ETH of stakers' money at the block.

## Reviewer notes

### Mechanism

updateRewards on the Keeper stores a root signed by six oracles. updateState on the vault proves its reward against that root and moves _totalAssets by the difference. A root that reports almost the whole vault as lost makes shares nearly free; a deposit then buys almost all of them. The next root restores the real figure, and the exit queue pays those shares at the restored price.

### Checks

- Executed on a fork of block 26,700,000. The Keeper's owner added six test keys as oracles, the stand-in for six forged ones. Two roots, one Keeper delay apart, turned a deposit of 100 ETH into 114.45 ETH. The same root signed by six keys that are not oracles was refused.
- The exit took every free ETH: 1,126.76 of the 1,141.19 ETH held is already set aside for earlier exits. The rest of the exit stays queued, to be paid as validators withdraw. The vault counts 58,555 ETH in all, most of it staked.
- Fix: the Keeper has no upgrade function, so StakeWise deploys a new Keeper and registers a new implementation, which this vault's admin then installs: several parties, MEDIUM.
- keeper-6b581546-forgeable-rewards-root covers the Keeper itself.
- eth_getCode at block 26,700,000: 130 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc can upgrade: _authorizeUpgrade in VaultVersion does not always revert
- Sourcify for 0xe6d8d8ac54461b1c5ed15740eee322043f696c08: verified, name ERC1967Proxy
- Sourcify for 0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc: verified, name EthVault
- value at block 26,700,000: 1,141.19 ETH + 2 priced tokens = $1,779,526

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written; the two-root attack executed on a fork.
- 2026-12-26: finder: checks added for facts the notes stated without one.
