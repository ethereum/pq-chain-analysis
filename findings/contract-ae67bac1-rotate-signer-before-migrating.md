---
id: contract-ae67bac1-rotate-signer-before-migrating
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
  address: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  code: bytecode
  code_url: https://etherscan.io/address/0xae67bac14d4828dbdc15892ffe29be5fc9d020da#code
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
  bytecode: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  has: 7338aa56ea360a25a7fff774ed1d544669512a04125af4
  says: the address is an EIP-1167 clone that delegates every call to logic 0x38aa56ea, fixed in its 45 bytes
  for:
  - notes
- id: init
  call: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  fn: initialized()(bool)
  is: true
  says: the clone is initialized
  for:
  - notes
- id: signer
  call: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  fn: assignedSigner()(address)
  is: '0x01c64afbc2d3074325098c1546dfb5171881b101'
  says: the stored signer the claim signature is compared with
  for:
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
  call: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  fn: isAdmins(address)(bool)
  args:
  - '0x01c64afbc2d3074325098c1546dfb5171881b101'
  is: true
  says: the signer is itself an admin of this clone
  for:
  - action
  - evidence-2
  - justification
  - what
- id: factory-admin
  call: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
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
  call: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  data: '0xae4f81e6000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003ade68b10000000000000000000000000000000000000000000000000000000000000041ef5a8ff102c99b1d27244879db6bad216b6cc197110b85512ce439e3931731025b6a84b21c632eeb362ce30ebe4b630a18412d781a0f1bc6f5ef90b89eb4cec41c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xae67bac14d4828dbdc15892ffe29be5fc9d020da':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: a claim of 1 ATH to 0xdead signed by a test key succeeds once slot 7 holds that key's address
  for:
  - evidence-1
  - what
- id: claim-bad
  call: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  data: '0xae4f81e6000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003ade68b10000000000000000000000000000000000000000000000000000000000000041ef5a8ff102c99b1d27244879db6bad216b6cc197110b85512ce439e3931731025b6a84b21c632eeb362ce30ebe4b630a18412d781a0f1bc6f5ef90b89eb4cec41c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: the same claim reverts with the real signer stored, so the signature is matched against the stored signer
  for:
  - evidence-1
  - what
- id: claim-1271
  call: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  data: '0xae4f81e6000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003ade68b10000000000000000000000000000000000000000000000000000000000000041ef5a8ff102c99b1d27244879db6bad216b6cc197110b85512ce439e3931731025b6a84b21c632eeb362ce30ebe4b630a18412d781a0f1bc6f5ef90b89eb4cec41c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xae67bac14d4828dbdc15892ffe29be5fc9d020da':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000c0de01'
    '0x0000000000000000000000000000000000c0de01':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: Invalid signature
  says: a contract signer answering every call with the ERC-1271 magic value is still refused
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x38aa56ea360a25a7fff774ed1d544669512a0412'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: rotate-ok
  call: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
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
  call: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  from: '0x000000000000000000000000000000000000beef'
  data: '0x8dca6850000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: Not an admin
  says: setAssignedSigner refuses a caller that is not an admin
  for:
  - evidence-2
- id: withdraw-ok
  call: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  from: '0x01c64afbc2d3074325098c1546dfb5171881b101'
  data: '0xf3fef3a3000000000000000000000000be0ed4138121ecfc5c0e56b40517da27e6c5226b0000000000000000000000000000000000000000000042438e61e789727b9400'
  is: 0x
  says: an admin can withdraw the clone's whole ATH balance directly, without a signature
  for:
  - evidence-2
- id: withdraw-deny
  call: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  from: '0x000000000000000000000000000000000000beef'
  data: '0xf3fef3a3000000000000000000000000be0ed4138121ecfc5c0e56b40517da27e6c5226b0000000000000000000000000000000000000000000042438e61e789727b9400'
  reverts_with: Not an admin
  says: withdraw refuses a caller that is not an admin
  for:
  - evidence-2
- id: bal
  call: '0xbe0ed4138121ecfc5c0e56b40517da27e6c5226b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  is: '312922379458338768000000'
  says: the clone holds 312,922.38 ATH (18 decimals)
  for:
  - evidence-2
  - what
- id: sym
  call: '0xbe0ed4138121ecfc5c0e56b40517da27e6c5226b'
  fn: symbol()(string)
  is: ATH
  says: the token the clone pays out has the symbol ATH
  for:
  - what
- id: tname
  call: '0xbe0ed4138121ecfc5c0e56b40517da27e6c5226b'
  fn: name()(string)
  is: Aethir Token
  says: the token's name is Aethir Token
  for:
  - notes
- id: tok
  call: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  fn: token()(address)
  is: '0xbe0ed4138121ecfc5c0e56b40517da27e6c5226b'
  says: the clone's token is ATH
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  is: 0
  says: the clone holds no ETH
  for:
  - notes
- id: contrib-admin
  call: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  from: '0x000000000000000000000000000000000000beef'
  data: '0xe8dfd061000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not an admin
  says: the signed contribution function refuses a caller that is not an admin
  for:
  - notes
- id: deal
  call: '0xae67bac14d4828dbdc15892ffe29be5fc9d020da'
  fn: dealSize()(uint256)
  is: 0
  says: the deal size is 0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ae67bac1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Clone of logic 0x38aa56ea (added for #3183): ATH claims pay only when the stored ECDSA signer 0x01c64afb
    signs (no code, 50 transactions), no ERC-1271 (a contract signer answering ERC-1271 is refused); that signer
    is an admin and can replace itself with setAssignedSigner. Claims live, contributions dormant. Migration notice,
    PQ-17, INFORMATIONAL; a candidate because whose its 312,922 ATH are stays open. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Override calls settle it: a test-key claim passes, the real signer and an ERC-1271 stub are refused, and the signer, a live admin, can call setAssignedSigner (claim-ok, claim-1271, rotate-ok)"
  claims: "5498db6e51294800450b61b492b925cb6bb68ff0c04ad0d6f2dc79902f9b73c7"
related: []
---

## What happens

This clone pays out the ATH tokens it holds when a claim carries an ECDSA signature from its stored signer, an ordinary account. If that account takes real code, claims fail until an admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x38aa56ea360a25a7fff774ed1d544669512a0412#code) recovers the claim signature and compares it with the stored signer; it never asks a signer through ERC-1271.
- [The clone](https://etherscan.io/address/0xae67bac14d4828dbdc15892ffe29be5fc9d020da) holds 312,922 ATH; its admins, the signer among them, can replace the signer or withdraw the tokens directly.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of unverified logic 0x38aa56ea, so it cannot be upgraded. claim((uint256[] ids, address recipient, uint256 amount), bytes sig) checks per-id claimed flags, builds an EIP-712 digest (domain OMG, version 1, chain 1, this clone; type Claim(uint256[] ids,address recipient,uint256 amount)), recovers the 65-byte signature through the precompile with all gas, requires it to equal slot 7 (assignedSigner, an EOA with nonce 50), calls the factory's emitClaim and transfers ATH. The override calls show a claim passes with a test key stored and fails with the real signer or with a contract signer that returns the ERC-1271 magic. setAssignedSigner and withdraw are gated by isAdmins; the signer and the factory are admins. Claim path: live at the block (initialized, no pause function in the selector list, 312,922 ATH held, a test-key claim executes). Contribution path (0xe8dfd061): admin-only and dealSize is 0; an admin can raise it with setDealSize.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused implementation: the clone is initialized with its own signer, token and balance (init, signer, bal).
- Ruled out: an ERC-1271 path: no isValidSignature selector in the logic, and a stub contract signer returning the magic value is refused (no1271, claim-1271).
- Ruled out: a fixed gas amount for the recovery: the STATICCALL forwards GAS (allgas), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed path: claims need only the signature and unclaimed ids, and a test-key claim executes (claim-ok).
- Ruled out: a key nobody can replace: setAssignedSigner is admin-only and the signer itself is a live admin (rotate-ok, signer-live).
- Ruled out: copies: clone 0x4e99ef60 runs the same logic with the same signer and has its own card; it pays WELL, this one pays ATH.

### Questions

- Whose is the clone's ATH: who funded it, and is it owed to claimants (admins can withdraw it)? ATH is not priced, so value.usd is 0 and whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
