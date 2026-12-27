---
id: ethfoxvault-4fef9d74-forgeable-rewards-root
format: 2
title: "StakeWise's EthFoxVault pays exits on a rewards root forged oracle keys can set"
status: confirmed
severity: MEDIUM
justification: "Six forged oracle keys drain it; the vault's admin can upgrade it once a new Keeper exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4fef9d741011476750a243ac70b9789a63dd47df"
  name: "EthFoxVault"
  project: stakewise
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4fef9d741011476750a243ac70b9789a63dd47df#code
  proxy_of: "0xaeae7d602b537b2065f3da05dcce754fb23a968d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xfd8100aa60f851e0eb585c7c893b8ef6a7f88788"
value:
  usd: 75990424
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
- {"id": "harvest", "source": "0xaeae7d602b537b2065f3da05dcce754fb23a968d", "file": "contracts/vaults/modules/VaultMev.sol", "line": 45, "has": ".harvest(harvestParams);", "says": "the vault takes its gain or loss from the Keeper", "for": ["what", "evidence-2"]}
- {"id": "gain", "source": "0xaeae7d602b537b2065f3da05dcce754fb23a968d", "file": "contracts/vaults/modules/VaultState.sol", "line": 122, "has": "_totalAssets = SafeCast.toUint128(newTotalAssets);", "says": "a gain raises the total its shares are priced on", "for": ["what", "evidence-2"]}
- {"id": "loss", "source": "0xaeae7d602b537b2065f3da05dcce754fb23a968d", "file": "contracts/vaults/modules/VaultState.sol", "line": 113, "has": "_totalAssets = SafeCast.toUint128(newTotalAssets);", "says": "a loss lowers that total, so shares get cheaper", "for": ["what", "notes"]}
- {"id": "pay", "source": "0xaeae7d602b537b2065f3da05dcce754fb23a968d", "file": "contracts/vaults/modules/VaultEnterExit.sol", "line": 120, "has": "_transferVaultAssets(msg.sender, claimedAssets);", "says": "a claimed exit is paid in the vault's ETH", "for": ["what", "notes"]}
- {"id": "impl", "storage": "0x4fef9d741011476750a243ac70b9789a63dd47df", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000aeae7d602b537b2065f3da05dcce754fb23a968d", "says": "the vault runs that implementation", "for": ["notes", "evidence-2"]}
- {"id": "keeper-in", "bytecode": "0xaeae7d602b537b2065f3da05dcce754fb23a968d", "has": "6b5815467da09daa7dc83db21c9239d98bb487b5", "says": "the implementation's code names this Keeper", "for": ["notes", "what"]}
- {"id": "upgrade", "source": "0xaeae7d602b537b2065f3da05dcce754fb23a968d", "file": "contracts/vaults/modules/VaultVersion.sol", "line": 42, "has": "function _authorizeUpgrade(address newImplementation) internal view override {", "says": "its admin can upgrade it to a registered implementation", "for": ["justification", "action"]}
- {"id": "admin", "call": "0x4fef9d741011476750a243ac70b9789a63dd47df", "fn": "admin()(address)", "is": "0xfd8100aa60f851e0eb585c7c893b8ef6a7f88788", "says": "the vault's admin", "for": ["admin", "justification", "action"]}
- {"id": "total", "call": "0x4fef9d741011476750a243ac70b9789a63dd47df", "fn": "totalAssets()(uint256)", "is": 59878555419106745135558, "says": "the total its shares are priced on, staked ETH included", "for": ["notes"]}
- {"id": "held", "call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x4fef9d741011476750a243ac70b9789a63dd47df"], "is": 48729899338773590109375, "says": "the ETH the vault holds at the block", "for": ["whose", "evidence-3", "notes"]}
- {"id": "author", "source": "0x6b5815467da09daa7dc83db21c9239d98bb487b5", "file": "contracts/keeper/Keeper.sol", "line": 16, "has": "@author StakeWise", "says": "the verified Keeper names StakeWise", "for": ["project"]}
- {"id": "admin-safe", "call": "0xfd8100aa60f851e0eb585c7c893b8ef6a7f88788", "fn": "getThreshold()(uint256)", "is": 3, "says": "the admin is a Safe that acts on three signatures", "for": ["notes"]}
- {"id": "fork-run", "ref": "https://github.com/ethereum/pq-chain-analysis/blob/d63ab6d067b5513f09dfd70f9d8fc749b5730e58/eth-holders/README.md", "says": "the record of the fork run: two forged roots turn 100 ETH into 33,928 ETH", "for": ["notes"]}
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Keeper ECDSA-recovers oracles (KeeperOracles 99), 6 of 11 set the root, vault moves _totalAssets by it (VaultState 113/122), pays exits in ETH (VaultEnterExit 120); vault holds 48,730 ETH."
  claims: "2776bb8d1d2bab44233e4923a756ba69bed8d2cea8dceb7930074ca8729870d0"
- who: "skylenet:T-01a2b5b1-fc98-74b2-99d6-7911234e9663, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 16 checks hold; the pinned fork record (eth-holders/README.md at d63ab6d) shows 100 ETH in, 33,928.07 ETH out and 14,901.83 ETH left, as the notes say"
  claims: "68e67ba7e118556c0022579acc61b2635c3d1233726efcfd2de4c4213b5c4315"
related:
- keeper-6b581546-forgeable-rewards-root
---

## What happens

This staking vault prices its shares on rewards that StakeWise's oracles sign. Six forged ECDSA keys can report a false loss, buy shares cheaply, then report the assets back. The attacker's exit takes ETH that belongs to the other stakers.

## Evidence

- The [Keeper](https://etherscan.io/address/0x6b5815467da09daa7dc83db21c9239d98bb487b5#code) recovers each oracle signature with ECDSA and accepts a rewards root signed by six of eleven oracles.
- The [vault](https://etherscan.io/address/0xaeae7d602b537b2065f3da05dcce754fb23a968d#code) adds or subtracts whatever that root reports from the assets its shares are priced on.
- The [vault](https://etherscan.io/address/0x4fef9d741011476750a243ac70b9789a63dd47df) holds 48,730 ETH of stakers' money at the block.

## Reviewer notes

### Mechanism

updateRewards on the Keeper stores a root signed by six oracles. updateState on the vault proves its reward against that root and moves _totalAssets by the difference. A root that reports almost the whole vault as lost makes shares nearly free; a deposit then buys almost all of them. The next root restores the real figure, and the exit queue pays those shares at the restored price.

### Checks

- Executed on a fork of block 26,700,000. The Keeper's owner added six test keys as oracles, the stand-in for six forged ones. Two roots, one Keeper delay apart, turned a deposit of 100 ETH into 33,928 ETH. The same root signed by six keys that are not oracles was refused.
- After that one run the vault still held 14,902 ETH.
- Fix: the Keeper has no upgrade function, so StakeWise deploys a new Keeper and registers a new implementation, which this vault's admin then installs: several parties, MEDIUM.
- keeper-6b581546-forgeable-rewards-root covers the Keeper itself.
- eth_getCode at block 26,700,000: 130 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xaeae7d602b537b2065f3da05dcce754fb23a968d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0xaeae7d602b537b2065f3da05dcce754fb23a968d can upgrade: _authorizeUpgrade in VaultVersion does not always revert
- Sourcify for 0x4fef9d741011476750a243ac70b9789a63dd47df: verified, name ERC1967Proxy
- Sourcify for 0xaeae7d602b537b2065f3da05dcce754fb23a968d: verified, name EthFoxVault
- value at block 26,700,000: 48,729.90 ETH + 4 priced tokens = $75,990,424

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written; the two-root attack executed on a fork.
- 2026-12-26: finder: checks added for facts the notes stated without one.
