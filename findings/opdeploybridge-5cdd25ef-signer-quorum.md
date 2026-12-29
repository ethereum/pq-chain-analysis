---
id: opdeploybridge-5cdd25ef-signer-quorum
format: 2
title: "Bitcoin bridge of OpDeploy coins mints on two forgeable guardian keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys mint all that holders moved to Bitcoin; the owner can hand control to a contract with another check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-27
block: 26724900
contract:
  address: "0x5cdd25efc258d56bf362713aa55c58265ee64372"
  name: "OpDeployBridge"
  project: opdeploy
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5cdd25efc258d56bf362713aa55c58265ee64372#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x17ac50068b55383979e5fb8209642156957d0c97"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand ownership to a contract with a post-quantum check that sets fresh guardians for one mint at a time."
evidence_level: executed
checks:
- id: "recover"
  source: "0x5cdd25efc258d56bf362713aa55c58265ee64372"
  file: "OpDeployBridge.sol"
  lines: [196, 197]
  has: "if (signer <= last || !isGuardian[signer]) revert InvalidSignatures();"
  says: "each signature is recovered with ECDSA and must be a guardian's"
  for: ["what", "evidence-1", "justification", "notes"]
- id: "mint"
  source: "0x5cdd25efc258d56bf362713aa55c58265ee64372"
  file: "OpDeployBridge.sol"
  line: 157
  has: "function mintFromBitcoin("
  says: "the mint is open to any caller"
  for: ["what", "evidence-1", "notes"]
- id: "mint-cap"
  source: "0x5cdd25efc258d56bf362713aa55c58265ee64372"
  file: "OpDeployCoin.sol"
  line: 79
  has: "if (amount > redeemedOut) revert ExceedsRedeemed();"
  says: "a mint cannot exceed what holders have moved out to Bitcoin"
  for: ["what", "whose", "evidence-2", "justification", "notes"]
- id: "threshold"
  call: "0x5cdd25efc258d56bf362713aa55c58265ee64372"
  fn: "threshold()(uint256)"
  is: 2
  says: "two signatures are enough"
  for: ["what", "evidence-1", "justification"]
- id: "guardians"
  call: "0x5cdd25efc258d56bf362713aa55c58265ee64372"
  fn: "guardianCount()(uint256)"
  is: 3
  says: "there are three guardians"
  for: ["what", "notes"]
- id: "setter"
  source: "0x5cdd25efc258d56bf362713aa55c58265ee64372"
  file: "OpDeployBridge.sol"
  line: 204
  has: "function setGuardian(address guardian, bool active) external onlyOwner {"
  says: "only the owner adds and removes guardians"
  for: ["evidence-3", "justification", "action"]
- id: "owner-now"
  call: "0x5cdd25efc258d56bf362713aa55c58265ee64372"
  fn: "owner()(address)"
  is: "0x17ac50068b55383979e5fb8209642156957d0c97"
  says: "the owner at the block"
  for: ["evidence-3", "notes"]
- id: "owner-plain"
  code: "0x17ac50068b55383979e5fb8209642156957d0c97"
  is: "empty"
  says: "the owner is a plain account"
  for: ["notes"]
- id: "hand-over"
  call: "0x5cdd25efc258d56bf362713aa55c58265ee64372"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x17ac50068b55383979e5fb8209642156957d0c97"
  is: "0x"
  says: "the owner can hand ownership on"
  for: ["justification", "action", "notes"]
- id: "project-name"
  source: "0x5cdd25efc258d56bf362713aa55c58265ee64372"
  file: "OpDeployBridge.sol"
  line: 17
  has: "OpDeploy"
  says: "the source names the project"
  for: ["project"]
- id: "unused"
  call: "0x5cdd25efc258d56bf362713aa55c58265ee64372"
  fn: "redemptionCount()(uint256)"
  is: 0
  says: "no holder has moved coins to Bitcoin yet"
  for: ["what", "notes"]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md"
  says: "the record of the fork run: two forged guardian signatures mint what holders moved out, and a new owner contract ends that"
  for: ["what", "justification", "action", "evidence-2", "evidence-3", "notes"]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: project 'opdeploy' rests on a line of this contract's own verified source and copies is 1, so no other deployer runs the code; guardians, capped mint and MEDIUM (one-time-signer route) hold."
  claims: "b969dcf8c34b88fb995505dbe5dc84655fbef6187cdf599c5a8ae2fc5ca0fd95"
related: []
---

## What happens

OpDeployBridge mints coins back on Ethereum when two of its three guardians sign, with ECDSA, that they returned from Bitcoin. A quantum attacker who derives two keys mints everything holders have moved out, and leaves them unable to return. Nobody has moved coins yet.

## Evidence

- [mintFromBitcoin](https://etherscan.io/address/0x5cdd25efc258d56bf362713aa55c58265ee64372#code) is open to any caller; it recovers each signature with ECDSA and needs two of the guardians.
- [The coin](https://etherscan.io/address/0x5cdd25efc258d56bf362713aa55c58265ee64372#code) caps the mint at what holders have moved out. In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md) two test guardians' signatures minted all of that, 1,000,000 coins, to a stranger.
- [The owner](https://etherscan.io/address/0x17ac50068b55383979e5fb8209642156957d0c97) sets the guardians. In the [fork run](https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md) a new owner contract added two fresh ones for one mint; forged mints were refused.

## Reviewer notes

### Mechanism

mintFromBitcoin (OpDeployBridge.sol line 157) hashes the coin, recipient, amount and Bitcoin output as EIP-712 data, and _checkSignatures recovers each signer in ascending order and requires isGuardian (lines 196-197). confirmEtching admits a coin on the same signatures, once it has graduated on the launchpad. The coin mints at most redeemedOut (OpDeployCoin.sol line 79), so a forger takes the claims of holders who burned coins to receive them on Bitcoin.

Rated MEDIUM (exposure rubric, step 3; the one-time-signer route, the owner, 2026-12-26). A new contract with its own check can take over as owner. It removes every signer in use, and in one transaction it sets two fresh ones, makes one mint and removes them. It never calls the fresh keys' accounts, so swapping their delegated code gains nothing. The owner is a plain account, so it has to hand over before its key can be forged. Rated by design: no coin has graduated yet.

### Checks

- eth_getCode at block 26,724,900: 8,781 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,724,900: 0x17ac50068b55383979e5fb8209642156957d0c97
- Sourcify for 0x5cdd25efc258d56bf362713aa55c58265ee64372: verified, name OpDeployBridge
- value at block 26,724,900: 0.00 ETH + 0 priced tokens = $0
- Guardians, from the constructor's events: 0x33b2ceec, 0x2313e553, 0x727334ad. isGuardian is true for each at the block.
- The fork run launched a coin on the bridge's own launchpad, bought it out so that it graduated, confirmed it with two test guardians and moved 1,000,000 coins out.
- The owner can pause mints; that strands coins moved to Bitcoin.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26724900.
- 2026-12-28: a check now shows whose money it is (the census on #6115).
