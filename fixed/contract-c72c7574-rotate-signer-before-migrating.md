---
id: contract-c72c7574-rotate-signer-before-migrating
format: 2
title: Single-owner relay account must rotate its key before taking real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the owner migrates unprepared; a signed forward can first replace the owner
  itself.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc72c757471c17d874fe9632bcdea24028968336b'
  code: bytecode
  code_url: https://etherscan.io/address/0xc72c757471c17d874fe9632bcdea24028968336b#code
  proxy_of: '0x92085d7d57c9a261cda2b0d4f016eb050d89f8d7'
  copies: 2
  family: 90ae04a03c6c33dcaf2a9e9e960df81a
  admin: '0x62432f56a56a14a5cb270ae5728544265d0cf89b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before the owner's account takes real code, replace the owner with a signed callType-1 forward that rewrites
  slot 1.
evidence_level: bytecode
checks:
- id: clone
  code: '0xc72c757471c17d874fe9632bcdea24028968336b'
  is: contract
  bytes: 45
  says: the account is a 45-byte minimal clone
  for:
  - evidence-1
  - what
- id: clonetarget
  bytecode: '0xc72c757471c17d874fe9632bcdea24028968336b'
  has: 92085d7d57c9a261cda2b0d4f016eb050d89f8d7
  says: the clone delegates to 0x92085d7d
  for:
  - evidence-1
- id: signed
  bytecode: '0x92085d7d57c9a261cda2b0d4f016eb050d89f8d7'
  has: 4f776e657220646964206e6f74207369676e2074686973206d6574612d747261
  says: the code holds the revert 'Owner did not sign this meta-transaction'
  for:
  - evidence-2
  - justification
  - what
- id: ownercmp
  bytecode: '0x92085d7d57c9a261cda2b0d4f016eb050d89f8d7'
  has: 6001546001600160a01b03908116911614
  says: the recovered address is compared with the address stored in slot 1 (SLOAD 1, mask, EQ)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: calltype-gate
  bytecode: '0x92085d7d57c9a261cda2b0d4f016eb050d89f8d7'
  has: 5369676e657220646964206e6f74207069636b20612076616c69642063616c6c
  says: the code reverts 'Signer did not pick a valid call...' for a callType other than call or delegatecall
  for:
  - evidence-3
  - what
- id: call-path
  bytecode: '0x92085d7d57c9a261cda2b0d4f016eb050d89f8d7'
  has: 6040518083038185875af1
  says: one branch runs CALL(target, value, data) with all gas
  for:
  - evidence-3
- id: delegatecall-path
  bytecode: '0x92085d7d57c9a261cda2b0d4f016eb050d89f8d7'
  has: 600060405180830381855af4
  says: the other branch runs DELEGATECALL(target, data) with all gas, in the account's own storage
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sel-fwd
  bytecode: '0x92085d7d57c9a261cda2b0d4f016eb050d89f8d7'
  has: 63412ae033
  says: the single meta-transaction entry point 0x412ae033 is in the dispatcher
  for:
  - what
- id: sel-batch
  bytecode: '0x92085d7d57c9a261cda2b0d4f016eb050d89f8d7'
  has: 63617f32e3
  says: the batch entry point 0x617f32e3 is in the dispatcher
  for:
  - what
- id: no1271
  bytecode: '0x92085d7d57c9a261cda2b0d4f016eb050d89f8d7'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - what
- id: no1271old
  bytecode: '0x92085d7d57c9a261cda2b0d4f016eb050d89f8d7'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - what
- id: owner
  call: '0xc72c757471c17d874fe9632bcdea24028968336b'
  fn: owner()(address)
  is: '0x62432f56a56a14a5cb270ae5728544265d0cf89b'
  says: the account's owner
  for:
  - evidence-1
  - what
  - whose
- id: slot1
  storage: '0xc72c757471c17d874fe9632bcdea24028968336b'
  slot: '0x1'
  is: '0x00000000000000000000000062432f56a56a14a5cb270ae5728544265d0cf89b'
  says: the owner is stored in slot 1, an ordinary storage slot
  for:
  - action
  - justification
  - what
- id: init-closed
  call: '0xc72c757471c17d874fe9632bcdea24028968336b'
  data: '0x19ab453c0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Owner is already set
  says: init cannot set a new owner once one is stored
  for:
  - notes
- id: ocode
  code: '0x62432f56a56a14a5cb270ae5728544265d0cf89b'
  is: empty
  says: the owner holds no code
  for:
  - evidence-1
  - whose
- id: onon
  nonce: '0x62432f56a56a14a5cb270ae5728544265d0cf89b'
  is: 4
  says: the owner has sent four transactions, so the key is live
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc72c757471c17d874fe9632bcdea24028968336b'
  is: '0'
  says: the account holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-c72c7574, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Clone account with one ECDSA owner (implementation 0x92085d7d unverified; same code shape as the
    confirmed sibling card 0x999408fd): a signed callType-1 forward runs owner-chosen code by DELEGATECALL in the
    account''s storage and can rewrite the owner slot, so the owner can rotate its key. Moved from wallets-fixed-signers
    to rotate-signer-before-migrating (PQ-17, INFORMATIONAL, from HIGH). No ERC-1271, recovery forwards all gas,
    no ETH (impact liveness); owner has no code. Refuter agrees; no corrections.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks: owner in slot 1 compared to ecrecover with all gas, callType-1 delegatecall lets a signed forward rewrite the owner, no 1271"
  claims: "c065509a1c3aedf9353395deb561b92e38de1d2a7961eb454b157e168f4a492a"
related: []
---

## What happens

This account runs a call only with its one owner's ECDSA signature; anyone may relay it. An owner whose account takes real code stops counting; an EIP-7702 delegation still works. A signed forward can delegatecall code that replaces the owner. The account holds no ETH at this block.

## Evidence

- [The account](https://etherscan.io/address/0xc72c757471c17d874fe9632bcdea24028968336b) is a minimal clone of unverified code; its owner is an ordinary key account.
- [Its code](https://etherscan.io/address/0x92085d7d57c9a261cda2b0d4f016eb050d89f8d7#code) reverts "Owner did not sign this meta-transaction" unless the recovered address is the stored owner.
- [The same code](https://etherscan.io/address/0x92085d7d57c9a261cda2b0d4f016eb050d89f8d7#code) delegatecalls an owner-named target once the owner signs callType 1, instead of calling it.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone that delegates every call to 0x92085d7d (unverified; the same logic, revert strings and selectors as 0x55b6be9e). Its runtime has init(address) (0x19ab453c, writes slot 1, reverts "Owner is already set" once set), owner() (slot 1), and two signed entry points, 0x412ae033 (one call) and 0x617f32e3 (a batch). Both recover the signer with ecrecover (STATICCALL to address 1 with all remaining gas), load slot 1 and compare (SLOAD 1, mask, EQ at 0x230 and 0x440), reverting "Owner did not sign this meta-transaction" on mismatch. Then callType 0 runs CALL(target, value, data) and callType 1 runs DELEGATECALL(target, data), both with all gas; any other value reverts "Signer did not pick a valid call...". A DELEGATECALL runs in this account's storage, so owner-chosen code can SSTORE a new owner into slot 1: the owner can rotate before migrating. At the block slot 1 holds 0x62432f56 (no code, nonce 4) and the account holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct path for the owner: the only CALLER byte in the implementation is inside the trailing metadata (disassembly), so no function checks msg.sender; only a valid signature reaches either call kind.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation, and the recovered address is compared with slot 1 only.
- Ruled out: a fixed signer with no rotation path (the row's old root issue): callType 1 delegatecalls owner-chosen code in this account's own storage, which can overwrite slot 1.
- Ruled out: re-initialising to a new owner: init reverts "Owner is already set" at the block.
- Ruled out: a break under the change alone: the recovery and both call kinds forward all remaining gas, so no fixed gas amount is involved.
- Ruled out: an unused address: this clone is initialised with its own owner in slot 1; the implementation 0x92085d7d has its own separate owner and is not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
