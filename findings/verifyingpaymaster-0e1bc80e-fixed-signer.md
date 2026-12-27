---
id: verifyingpaymaster-0e1bc80e-fixed-signer
format: 2
title: 'VerifyingPaymaster: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the signer is fixed, so a new paymaster is then needed.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0e1bc80e68e7a8cc64eb73e24f81d2251fea8f1b"
  name: "VerifyingPaymaster"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0e1bc80e68e7a8cc64eb73e24f81d2251fea8f1b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1c1b49f2f248eb12a5083fe2596feef61d5f987c"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x0e1bc80e68e7a8cc64eb73e24f81d2251fea8f1b'
  file: lib/account-abstraction/contracts/samples/VerifyingPaymaster.sol
  line: 83
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: a sponsorship counts only when ECDSA recovers verifyingSigner
  for: [evidence-1, what, justification]
- id: immut
  source: '0x0e1bc80e68e7a8cc64eb73e24f81d2251fea8f1b'
  file: lib/account-abstraction/contracts/samples/VerifyingPaymaster.sol
  line: 25
  has: address public immutable verifyingSigner;
  says: the signer is immutable
  for: [evidence-2, justification, action]
- id: ctor
  source: '0x0e1bc80e68e7a8cc64eb73e24f81d2251fea8f1b'
  file: lib/account-abstraction/contracts/samples/VerifyingPaymaster.sol
  line: 32
  has: verifyingSigner = _verifyingSigner;
  says: the signer is set in the constructor
  for: [evidence-2]
- id: withdraw
  source: '0x0e1bc80e68e7a8cc64eb73e24f81d2251fea8f1b'
  file: lib/account-abstraction/contracts/core/BasePaymaster.sol
  line: 108
  has: ) public onlyOwner {
  says: the owner can withdraw the paymaster's EntryPoint deposit with withdrawTo
  for: [whose, notes]
- id: signer
  call: '0x0e1bc80e68e7a8cc64eb73e24f81d2251fea8f1b'
  fn: verifyingSigner()(address)
  is: '0x5b4b39f13aef21390b4c9ef71174cc9708dcd24f'
  says: the signer at the block
  for: [evidence-3, action]
- id: signer-eoa
  code: '0x5b4b39f13aef21390b4c9ef71174cc9708dcd24f'
  is: empty
  says: the signer has no code at the block
  for: [evidence-3, what]
- id: deposit
  call: '0x0e1bc80e68e7a8cc64eb73e24f81d2251fea8f1b'
  fn: getDeposit()(uint256)
  is: '10000000000000000'
  says: the paymaster has 0.01 ETH deposited at the EntryPoint
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: no-setter-signer
  selector: '0x0e1bc80e68e7a8cc64eb73e24f81d2251fea8f1b'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner function
  for:
  - notes
- id: no-setter-update
  selector: '0x0e1bc80e68e7a8cc64eb73e24f81d2251fea8f1b'
  fn: updateVerifyingSigner(address)
  absent: true
  says: the code has no updateVerifyingSigner function
  for:
  - notes
sources:
- who: "fradamt-agent:01a25d0c-d6be (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a261d8-9b70-76ac-90b2-450179723d5d, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validatePaymasterUserOp (VerifyingPaymaster.sol:83) fails unless ECDSA.recover gives immutable verifyingSigner; no setter"
  claims: "9b55a3838007e26024ffeed96e5e691228dd6b488ed99f9649d16316b10eab69"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the stored or fixed signer; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "34199cfe96ad3294b8516f682ddb8385842797dd7618a991ce73984626f8bdca"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-vouch stands: verifyingSigner is an immutable set in the constructor and no signer setter exists (new checks ok); the owner's only power over funds is withdrawTo."
  claims: "d3d4ce977fd73da096323ad064420d4d2eaa617efeacc8d39963539403e4e708"
related: []
---

## What happens

This ERC-4337 VerifyingPaymaster pays gas for a user operation only when its paymaster data carries an ECDSA signature by a signer fixed at deployment. If that account takes real code, its sponsorships are refused: the recovery runs before any code of the signer.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x0e1bc80e68e7a8cc64eb73e24f81d2251fea8f1b#code) recovers the signature with ECDSA and accepts only verifyingSigner.
- verifyingSigner is [immutable](https://etherscan.io/address/0x0e1bc80e68e7a8cc64eb73e24f81d2251fea8f1b#code), set in the constructor, with no setter.
- The signer at the block is [0x5b4b…d24f](https://etherscan.io/address/0x5b4b39f13aef21390b4c9ef71174cc9708dcd24f), an account without code.

## Reviewer notes

### Mechanism

_validatePaymasterUserOp (lib/account-abstraction/contracts/samples/VerifyingPaymaster.sol, 72-90) hashes the operation with getHash, makes it an eth-signed message and returns a failed validation unless ECDSA.recover gives verifyingSigner (83). verifyingSigner is immutable and set in the constructor (25, 32). Under EIP-8151 the recovery returns no address for a signer with real code, so every sponsorship fails; a delegated account still recovers. Nothing is locked: the owner withdraws the 0.01 ETH EntryPoint deposit with withdrawTo (BasePaymaster.sol 105-108), which needs no signature.

### Checks

- Header facts: this address alone, at block 26,590,000; the contract itself holds no ETH, and its deposit sits at the EntryPoint.
- Ruled out: an ERC-1271 path for a signer with code: the paymaster calls ECDSA.recover only.
- Ruled out: a setter for the signer: verifyingSigner is immutable.
- Not filed here: the quantum-exposure side of a fixed ECDSA sponsor key (the paymaster-signer issue) is a separate card when someone files it.

### History

- 2026-12-09: flagged by the post-snapshot scan (#465).
- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000 and judged from verified source.
- 2026-12-10: checked by skylenet:T-01a261d8 (Claude), task #1427: comparison of the recovered signer re-read, facts re-run at the block; confirmed.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: #5704 ruling (AGENTS.md ruling 1 of 2026-12-23): the signer is an immutable set in the constructor and no function replaces it, so unfixed no-vouch stands.
