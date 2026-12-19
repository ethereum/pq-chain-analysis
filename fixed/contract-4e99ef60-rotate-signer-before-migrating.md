---
id: contract-4e99ef60-rotate-signer-before-migrating
format: 2
title: Token claims stop if the claim signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code; an admin, the signer included, can replace it
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  code: bytecode
  code_url: https://etherscan.io/address/0x4e99ef6045a6da72ac050362247bffdd7c86f280#code
  proxy_of: '0x38aa56ea360a25a7fff774ed1d544669512a0412'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the claim signer with setAssignedSigner before that signer's account moves to real code.
evidence_level: executed
checks:
- id: clone
  bytecode: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  has: 7338aa56ea360a25a7fff774ed1d544669512a04125af4
  says: the address is an EIP-1167 clone that delegates every call to logic 0x38aa56ea, fixed in its 45 bytes
  for:
  - notes
- id: init
  call: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  fn: initialized()(bool)
  is: true
  says: the clone is initialized
  for:
  - notes
- id: signer
  call: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  fn: assignedSigner()(address)
  is: '0x01c64afbc2d3074325098c1546dfb5171881b101'
  says: the stored signer the claim signature is compared with
  for:
  - justification
  - what
- id: signer-eoa
  code: '0x01c64afbc2d3074325098c1546dfb5171881b101'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: signer-live
  nonce: '0x01c64afbc2d3074325098c1546dfb5171881b101'
  is: 50
  says: the signer account has sent 50 transactions, so its key is in use
  for:
  - notes
- id: signer-admin
  call: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  fn: isAdmins(address)(bool)
  args:
  - '0x01c64afbc2d3074325098c1546dfb5171881b101'
  is: true
  says: the signer is itself an admin of the clone
  for:
  - action
  - evidence-2
  - justification
  - what
- id: factory-admin
  call: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  fn: isAdmins(address)(bool)
  args:
  - '0x023425a794c269217334bcc63c70a27f9e74bbb7'
  is: true
  says: the factory 0x023425a7 is an admin too
  for:
  - notes
- id: cmp
  bytecode: '0x38aa56ea360a25a7fff774ed1d544669512a0412'
  has: 6007549091506001600160a01b03808316911614
  says: the logic compares the recovered address with storage slot 7, the assigned signer
  for:
  - evidence-1
- id: allgas
  bytecode: '0x38aa56ea360a25a7fff774ed1d544669512a0412'
  has: 855afa15
  says: the call to the recovery precompile forwards all remaining gas (GAS before STATICCALL), no fixed amount
  for:
  - notes
- id: claim-ok
  call: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  data: '0xae4f81e6000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000413779080f023bf97fbe75998229e04c58aa2f0f87564f3fd8e022af2c187ddfd553a53091e157f5fed26d86b3a5c047433e46c6bf3a566ec4a414a84ed453b03e1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x4e99ef6045a6da72ac050362247bffdd7c86f280':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 0x
  says: a claim of 1 WELL to 0xdead signed by a test key succeeds once slot 7 holds that key's address
  for:
  - evidence-1
  - what
- id: claim-bad
  call: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  data: '0xae4f81e6000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000413779080f023bf97fbe75998229e04c58aa2f0f87564f3fd8e022af2c187ddfd553a53091e157f5fed26d86b3a5c047433e46c6bf3a566ec4a414a84ed453b03e1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: the same claim reverts with the real signer stored, so the signature is matched against the stored signer
  for:
  - evidence-1
  - what
- id: claim-1271
  call: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  data: '0xae4f81e6000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000413779080f023bf97fbe75998229e04c58aa2f0f87564f3fd8e022af2c187ddfd553a53091e157f5fed26d86b3a5c047433e46c6bf3a566ec4a414a84ed453b03e1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x4e99ef6045a6da72ac050362247bffdd7c86f280':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000c0de01'
    '0x0000000000000000000000000000000000c0de01':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: Invalid signature
  says: 'with a contract signer that answers every call with the ERC-1271 magic value, the 65-byte claim signature
    is still refused: no ERC-1271 path'
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x38aa56ea360a25a7fff774ed1d544669512a0412'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: rotate-ok
  call: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  from: '0x01c64afbc2d3074325098c1546dfb5171881b101'
  data: '0x8dca6850000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: the signer, as an admin, can call setAssignedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-deny
  call: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  from: '0x000000000000000000000000000000000000beef'
  data: '0x8dca6850000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: Not an admin
  says: setAssignedSigner is admin-only
  for:
  - evidence-2
- id: withdraw-ok
  call: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  from: '0x01c64afbc2d3074325098c1546dfb5171881b101'
  data: '0xf3fef3a300000000000000000000000063696fc66795b51d02c1590b536484a41fbddf9a0000000000000000000000000000000000000000002585f45bd2784c8a6bea00'
  is: 0x
  says: an admin can withdraw the clone's whole WELL balance directly, without a signature
  for:
  - evidence-2
- id: bal
  call: '0x63696fc66795b51d02c1590b536484a41fbddf9a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  is: '45362837690000000104000000'
  says: the clone holds 45,362,837.69 WELL (18 decimals)
  for:
  - evidence-2
  - what
- id: sym
  call: '0x63696fc66795b51d02c1590b536484a41fbddf9a'
  fn: symbol()(string)
  is: WELL
  says: the token the clone pays out is WELL
  for:
  - what
- id: tok
  call: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  fn: token()(address)
  is: '0x63696fc66795b51d02c1590b536484a41fbddf9a'
  says: the clone's token is WELL
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  is: 0
  says: the clone holds no ETH
  for:
  - notes
- id: contrib-admin
  call: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  from: '0x000000000000000000000000000000000000beef'
  data: '0xe8dfd061000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not an admin
  says: the signed contribution function is admin-only
  for:
  - justification
- id: deal
  call: '0x4e99ef6045a6da72ac050362247bffdd7c86f280'
  fn: dealSize()(uint256)
  is: 0
  says: the deal size is 0, so a signed contribution of any positive amount reverts until an admin raises it
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-4e99ef60, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1167 clone of removed logic 0x38aa56ea (unverified): claims pay out the WELL it holds only
    with an ECDSA signature from the stored signer (no ERC-1271 path); the signer is an admin that can replace itself
    or withdraw every token unsigned; the clone cannot be upgraded. Claims live (last 2025-11-03); contributions
    dormant (dealSize 0). Re-rated LOW to INFORMATIONAL (migration notice). Stays a candidate: whose the 45.4M WELL
    is (funded by 0xb88955d6, paid to deal-166 claimants) is open. Clone 0xae67bac1 runs the same code with the
    same signer and has no row (the lead''s). The refuter agreed with no objections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and override calls back each claim: claim ECDSA vs stored signer, no 1271, admin rotates; WELL held. Candidate PQ-17 INFORMATIONAL fits."
  claims: "62461a61a7c2c1cd3cc68c870b62d47f51962dbe38f0640abb54ba183564334a"
related: []
---

## What happens

This clone pays out WELL tokens it holds when a claim carries an ECDSA signature from its stored signer, an ordinary account. If that account takes real code, claims fail until an admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x38aa56ea360a25a7fff774ed1d544669512a0412#code) recovers the claim signature and compares it with the stored signer; it never asks a signer through ERC-1271.
- [The clone](https://etherscan.io/address/0x4e99ef6045a6da72ac050362247bffdd7c86f280) holds 45,362,837 WELL; its admins, the signer among them, can replace the signer or withdraw tokens directly.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of unverified logic 0x38aa56ea, so it cannot be upgraded. claim((uint256[] ids, address to, uint256 amount), bytes sig) marks each id claimed (reverting on a claimed one), builds an EIP-712 digest (domain OMG, version 1, chain 1, this clone), recovers the 65-byte signature through the precompile with all gas, requires it to equal slot 7 (assignedSigner, an EOA with nonce 50), calls the factory's emitClaim and transfers WELL to the recipient. The executed override calls show a claim passes with a test key stored and fails with the real one or with a contract signer that returns the ERC-1271 magic. The second signed function (selector 0xe8dfd061) is admin-only, checks a per-user nonce, the same signer, the deal size and a per-user limit, and only records contributions and calls the factory's emitContribute; it moves no tokens (bytecode reading). setAssignedSigner, setAdmins, setDealSize, setToken, setFactory and withdraw(token, amount) are gated by the isAdmins mapping; the signer and the factory are admins. Claim path: live, gated only by the signature and per-id claimed flags. Contribution path: dormant, dealSize is 0, an admin can raise it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused implementation: the clone is initialized with its own signer, token and balance (init, signer, bal).
- Ruled out: an ERC-1271 path: no isValidSignature call in the logic, and a stub contract signer returning the magic value is refused (no1271, claim-1271).
- Ruled out: a fixed gas amount for the recovery: the STATICCALL forwards GAS (allgas), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed path: the clone holds 45,362,837 WELL and claims need only the signature and unclaimed ids; the contribution path is dormant (dealSize 0) but admins can reopen it.
- Ruled out: a key nobody can replace: setAssignedSigner is admin-only, and the signer itself is a live admin (nonce 50) that can still call it directly after moving to code.
- Ruled out: copies: clone 0xae67bac1 runs the same logic with the same signer and has no row; it is the lead's to add.

### Questions

- Whose is the clone's WELL: who funded it, and is it owed to claimants (admins can withdraw it)? whose is left empty until a funding check shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
