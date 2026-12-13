---
id: subapimultisig-00000000-rotate-signer-before-migrating
format: 2
title: Multisig owners must be swapped out before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; the multisig can swap an owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000000d60704384100a29efb6c9cf8cd72820'
  name: SubAPIMultiSig
  code: verified
  code_url: https://etherscan.io/address/0x000000000d60704384100a29efb6c9cf8cd72820#code
  copies: 4
  family: dbf253097c77b3fa4476d6bd4e44b75d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an owner with swapOwner, through exec, before that owner moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x000000000d60704384100a29efb6c9cf8cd72820'
  file: src/SubAPIMultiSig.sol
  lines:
  - 24
  - 30
  has: address currentOwner = ECDSA.recover(messageDigest, signature);
  says: each of threshold signatures is recovered with ECDSA and must be a stored owner in ascending order
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x000000000d60704384100a29efb6c9cf8cd72820'
  file: src/SubAPIMultiSig.sol
  lines:
  - 41
  - 52
  has: '(success,) = to.call{value: value}(data);'
  says: exec checks the signatures and then calls any target with any data, itself included
  for:
  - action
  - evidence-2
  - what
- id: swap
  source: '0x000000000d60704384100a29efb6c9cf8cd72820'
  file: lib/safe-smart-account/contracts/base/OwnerManager.sol
  lines:
  - 94
  - 108
  has: owners[oldOwner] = address(0);
  says: swapOwner replaces an owner, and is authorized
  for:
  - action
  - evidence-2
  - justification
- id: self
  source: '0x000000000d60704384100a29efb6c9cf8cd72820'
  file: lib/safe-smart-account/contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized functions accept only a call from the multisig itself
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0x000000000d60704384100a29efb6c9cf8cd72820'
  fn: getThreshold()(uint256)
  args: []
  is: '3'
  says: three owner signatures are required at the block
  for:
  - evidence-1
  - what
- id: owners
  call: '0x000000000d60704384100a29efb6c9cf8cd72820'
  fn: getOwners()(address[])
  args: []
  is:
  - '0x178e699c9a6bb2cd624557fbd85ed219e6faba77'
  - '0x9f33a4809aa708d7a399fedba514e0a0d15efa85'
  - '0xa4be619e8c0e3889f5fa28bb0393a4862cad35ad'
  - '0xb9a0cadd13c5d534b034d878b2fca9e5a6e1e3a4'
  - '0xfa5727be643dba6599fc7f812fe60da3264a8205'
  says: five owners are set at the block
  for:
  - what
- id: no1271
  bytecode: '0x000000000d60704384100a29efb6c9cf8cd72820'
  has: 1626ba7e
  absent: true
  says: the code never uses the ERC-1271 selector
  for:
  - what
- id: no1271oz
  bytecode: '0x000000000d60704384100a29efb6c9cf8cd72820'
  has: 0b135d3f
  absent: true
  says: nor its shifted form
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SubAPIMultiSig (verified): exec runs a call once 3 of the 5 stored owners sign with ECDSA; no
    ERC-1271 selector in either form; all five owners have no code at the block; swapOwner is reachable only through
    exec, so the owners can replace one before it migrates. exec passes the sender''s gas, no fixed amount; the
    family''s failing replay is on the copy 0x1cfdac25, not here. Migration notice under PQ-17, INFORMATIONAL (re-rated
    from the study''s LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures (SubAPIMultiSig.sol:24-30) recovers 3 of 5 stored owners with ECDSA, no 1271 selector either form; swapOwner is self-authorized via exec"
  claims: "e99c924c11d23454f989e43e766272adc54053dfe5f80d60f2787bde17bba00d"
related: []
---

## What happens

This multisig runs any call through exec once 3 of its 5 owners sign with ECDSA. An owner whose account moves to real code stops counting; an EIP-7702 delegation keeps working. If three owners move, nothing can be executed.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x000000000d60704384100a29efb6c9cf8cd72820#code) recovers each of the threshold signatures with ECDSA and requires a stored owner.
- [swapOwner](https://etherscan.io/address/0x000000000d60704384100a29efb6c9cf8cd72820#code) replaces an owner when the multisig calls itself through exec.

## Reviewer notes

### Mechanism

exec (SubAPIMultiSig.sol 41-52) hashes chain id, this address, target, value, expiration and data, then _checkSigs requires the expiration ahead and the hash unused, and verifySignatures (19-33) recovers threshold signatures with OpenZeppelin 4.9.2 ECDSA.recover (plain ecrecover with all gas), in ascending order, each a stored owner. Then it calls the target. Owner management is Safe's OwnerManager: swapOwner, addOwnerWithThreshold, removeOwner and changeThreshold are authorized, which requires msg.sender == address(this), reachable by exec with to = this address. At the block the threshold is 3 and getOwners returns 5 EOAs with no code. No ERC-1271 call exists, so an owner with real code recovers nothing under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the runtime holds neither 1626ba7e, 0b135d3f nor 20c13b0b, and verifySignatures has no such branch (lines 19-33).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity ecrecover, which forwards all gas.
- Ruled out: the family's replay 0xf7a7191b95d310b27ad0de4c3566af945009b5cdb26f44b33e7668f4d022b724 fails under EIP-8151 alone with OutOfGas at a gas limit equal to gas used, but it calls the copy 0x1cfdac253d1328210db477f93612fc5abb93186b (different code hash), not this address: a sender-gas-limits card for that copy, not here.
- Ruled out: key-state: all 5 owners are EOAs without code at the block (cast code returns 0x).
- Ruled out: the dossier shows no calls to this address in the 90 days to the block and its last known recoveries at block 19,989,044; the owners stay live (two have sent transactions) and can execute again, so the path is not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
