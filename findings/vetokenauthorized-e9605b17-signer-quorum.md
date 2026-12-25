---
id: vetokenauthorized-e9605b17-signer-quorum
format: 2
title: "Token lock rests on two of three validators' forgeable signatures"
status: confirmed
severity: LOW
justification: "Forged approvals only open a user's own lock; the admin Safe can replace the validators by a direct call."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  name: "VeTokenAuthorized"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe9605b179259c73eb7f09d74c166d34b5934d66f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4105fe9e6fb0b63c939b395c712713f34b783130"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a lock that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "recover1"
  source: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  file: "contracts/VeTokenAuthorized.sol"
  lines: [325, 340]
  has: ") == validator;"
  says: "the ECDSA-recovered address must equal the stored validator, after deadline and reuse checks"
  for: [evidence-1, what, notes]
- id: "recover2"
  source: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  file: "contracts/VeTokenAuthorized.sol"
  lines: [351, 365]
  has: "ECDSA.recover("
  says: "the second variant recovers with ECDSA too"
  for: [what, notes]
- id: "recover3"
  source: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  file: "contracts/VeTokenAuthorized.sol"
  lines: [375, 388]
  has: "ECDSA.recover("
  says: "the withdraw variant recovers with ECDSA too"
  for: [what, justification, action, notes]
- id: "quorum"
  source: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  file: "contracts/VeTokenAuthorized.sol"
  line: 84
  has: "require(validSignaturesCount >= validationTreshold, \"not enough valid signatures\");"
  says: "the number of valid validator signatures must reach the threshold"
  for: [evidence-1, what, justification, action, notes]
- id: "wd-guard"
  source: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  file: "contracts/VeTokenAuthorized.sol"
  lines: [258, 295]
  has: "revert(\"restricted\");"
  says: "withdraw goes through onlyAuthorized and the unsigned versions revert"
  for: [what, notes]
- id: "add"
  source: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  file: "contracts/VeTokenAuthorized.sol"
  lines: [153, 157]
  has: "function addValidator(address _account) external onlyAdmin {"
  says: "the admin adds a validator"
  for: [evidence-2, notes]
- id: "remove"
  source: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  file: "contracts/VeTokenAuthorized.sol"
  lines: [163, 167]
  has: "validators.remove(_account);"
  says: "the admin removes a validator"
  for: [evidence-2, notes]
- id: "thresh-set"
  source: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  file: "contracts/VeTokenAuthorized.sol"
  lines: [143, 147]
  has: "function setTreshold(uint256 _newTreshold) external onlyAdmin {"
  says: "the admin sets the threshold, down to zero"
  for: [evidence-2, notes]
- id: "validators"
  call: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  fn: "getValidatorsCount()(uint256)"
  is: 3
  says: "three validators are stored"
  for: [what, notes]
- id: "thresh"
  call: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  fn: "validationTreshold()(uint256)"
  is: 2
  says: "two valid signatures are required"
  for: [what, notes]
- id: "paused"
  call: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused"
  for: [what, notes]
- id: "admin"
  call: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  fn: "admin()(address)"
  is: "0x4105fe9e6fb0b63c939b395c712713f34b783130"
  says: "the admin"
  for: [evidence-2, notes]
- id: "bal"
  call: "0x6690e28e0b415902444e9d2abb2d48dbfd03b376"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe9605b179259c73eb7f09d74c166d34b5934d66f"]
  is: "600004784620000000000000000"
  says: "the contract holds 600,004,784.62 tokens (18 decimals)"
  for: [what, notes]
- id: "symbol"
  call: "0x6690e28e0b415902444e9d2abb2d48dbfd03b376"
  fn: "symbol()(string)"
  is: "UF"
  says: "the locked token's symbol is UF"
  for: [what, notes]
- id: "locked"
  call: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  fn: "lockedSupply()(uint256)"
  is: "600004784620000000000000000"
  says: "the sum of the locks equals the balance"
  for: [what, notes]
- id: "decimals"
  call: "0x6690e28e0b415902444e9d2abb2d48dbfd03b376"
  fn: "decimals()(uint8)"
  is: 18
  says: "the token has 18 decimals"
  for: [what, notes]
- id: "set-threshold"
  call: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  data: "0xbc84a2690000000000000000000000000000000000000000000000000000000000000001"
  from: "0x4105fe9e6fb0b63c939b395c712713f34b783130"
  is: "0x"
  says: "the admin can change the threshold"
  for: [evidence-2, justification, action, notes]
- id: "set-threshold-other"
  call: "0xe9605b179259c73eb7f09d74c166d34b5934d66f"
  data: "0xbc84a2690000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: token lock rests on two of three validators' forgeable signatures."
  claims: "598dd05dacdd100a9dc76b426be2a392e55663b0fe1612a62e1b072fd616744c"
related:
- vetokenauthorized-e9605b17-rotate-signer-before-migrating
---

## What happens

Users of this lock, which holds 600 million UF, can create, extend and withdraw their own locks only with ECDSA signatures from two of its three validators. A quantum attacker who derives two keys can approve actions on its own lock. Other users' tokens aren't exposed.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xe9605b179259c73eb7f09d74c166d34b5934d66f#code) compares the ECDSA-recovered address with each stored validator and counts matches against the threshold.
- [addValidator, removeValidator and setTreshold](https://etherscan.io/address/0xe9605b179259c73eb7f09d74c166d34b5934d66f#code) let the admin, a 2-of-3 Safe, change the validators and the threshold.

## Reviewer notes

### Mechanism

createLock, increaseAmount, increaseUnlockTime and withdraw (VeTokenAuthorized.sol 177-275) run onlyAuthorized: _verifySignature (316-389) recovers a hash over the action, its values, a deadline, a nonce, msg.sender and the chain id with ECDSA and compares it with each stored validator; validationTreshold matches are needed. addValidator, removeValidator and setTreshold are the admin's. The signed path is live: the contract is not paused, three validators and threshold 2 are set, and the signed actions are open to any account. Rated LOW (exposure rubric): msg.sender's own lock is all that a forged approval reaches.

### Checks

- eth_getCode at block 26,700,000: 19,169 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0x4105fe9e6fb0b63c939b395c712713f34b783130
- Sourcify for 0xe9605b179259c73eb7f09d74c166d34b5934d66f: verified, name VeTokenAuthorized
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: withdrawing another user's lock: the signed hash and the lock are the caller's.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
