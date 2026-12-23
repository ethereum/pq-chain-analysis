---
id: contract-896f4d49-signed-shortcut-lost
format: 2
title: SY-testFRAX-USDC holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder with real code; approve by direct call stays open, so nothing
  locks.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x896f4d49916ac5cfc36d7a260a7039ba4ea317b6'
  code: bytecode
  code_url: https://etherscan.io/address/0x896f4d49916ac5cfc36d7a260a7039ba4ea317b6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: before moving an account to real code, plan to call approve directly instead of signing permits.'
evidence_level: bytecode
checks:
- id: name
  call: '0x896f4d49916ac5cfc36d7a260a7039ba4ea317b6'
  fn: name()(string)
  is: SY-testFRAX-USDC
  says: the token's name on chain
  for:
  - what
- id: permit-ok
  call: '0x896f4d49916ac5cfc36d7a260a7039ba4ea317b6'
  data: '0xd505accf000000000000000000000000260802ac3c5dca5cdb7e38eda855c796b4da401b000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b543274623760cf2636de0aa25ae22e004feafccf22766abaacf676b1a6cd44a9118bd5220e96700980e771fd1cf0555ed18f4155b7fab57858ac0cf4f6f19ec2'
  is: 0x
  says: a permit for a fresh key's address, signed by that key with ECDSA and sent by anyone, succeeds at the block
  for:
  - justification
  - what
- id: permit-bad
  call: '0x896f4d49916ac5cfc36d7a260a7039ba4ea317b6'
  data: '0xd505accf000000000000000000000000260802ac3c5dca5cdb7e38eda855c796b4da401b000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bc6d28d6efb6b685508083881a180246641ed7637901332fca2c02e477fd0ec8a668659a4a9201e3cc88f6f70e1a1a353c7e083ac9c26e7e5ee5803f5c69bf2fc'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same permit signed by another key reverts: the recovered address must equal the owner named in the
    call'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert-string
  bytecode: '0x896f4d49916ac5cfc36d7a260a7039ba4ea317b6'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the runtime code holds the permit''s ''ERC20Permit: invalid signature'' revert reason'
  for:
  - evidence-1
- id: approve
  call: '0x896f4d49916ac5cfc36d7a260a7039ba4ea317b6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x260802aC3c5DcA5CDB7E38eDa855C796B4DA401b'
  is: true
  says: a holder grants an allowance by calling approve directly
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x896f4d49916ac5cfc36d7a260a7039ba4ea317b6'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: nopause
  selector: '0x896f4d49916ac5cfc36d7a260a7039ba4ea317b6'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: nounpause
  selector: '0x896f4d49916ac5cfc36d7a260a7039ba4ea317b6'
  fn: unpause()
  absent: true
  says: the code has no unpause function
  for:
  - what
- id: nopaused
  selector: '0x896f4d49916ac5cfc36d7a260a7039ba4ea317b6'
  fn: paused()(bool)
  absent: true
  says: the code has no paused flag reader
  for:
  - what
- id: noowner
  selector: '0x896f4d49916ac5cfc36d7a260a7039ba4ea317b6'
  fn: owner()(address)
  absent: true
  says: the code has no owner function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-896f4d49, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified SY-testFRAX-USDC token: permit accepts only ECDSA, no ERC-1271; a holder whose account
    takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live (no owner, pause or upgrade).
    Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad show permit needs the holder's ECDSA key, 0x1626ba7e absent, approve works by direct call; no pause/owner selectors back the stated live path"
  claims: "944b5f70f8b5264c8f018831b4f5bb27b462e69ec2fa33bda7142fcd0a50151c"
related: []
---

## What happens

SY-testFRAX-USDC lets a holder grant an allowance by an ECDSA-signed permit anyone submits; the signer must be the holder. Permit is live: no pause or owner switch, only a deadline and a nonce. A holder whose account takes real code loses permit; calling approve directly still works.

## Evidence

- The [bytecode](https://etherscan.io/address/0x896f4d49916ac5cfc36d7a260a7039ba4ea317b6#code) rejects a permit whose signer is not the holder and has no ERC-1271 call.

## Reviewer notes

### Mechanism

The code is unverified. Its permit (selector 0xd505accf) builds the EIP-712 digest from the domain separator and the standard Permit type hash, recovers the signer with ECDSA and reverts with 'ERC20Permit: invalid signature' when the signer is not the owner. A simulated permit for a fresh key's own address, signed by that key, succeeds at the block; the same permit signed by another key reverts with that reason. The runtime code holds no ERC-1271 isValidSignature selector, so an owner with real code has no other way through permit. approve(address,uint256) is open to any holder by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a pause or owner switch on permit: the runtime code has no pause(), unpause(), paused() or owner() selector.
- Ruled out: an ERC-1271 path for owners with code: selector 0x1626ba7e is absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
