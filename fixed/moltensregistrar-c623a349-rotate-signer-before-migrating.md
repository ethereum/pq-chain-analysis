---
id: moltensregistrar-c623a349-rotate-signer-before-migrating
format: 2
title: moltbook.eth registrar's voucher signer must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Registration stops once the signer's account takes real code; the owner can set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc623a349c0af7ba970d031e0c2538bda6a0de7cb'
  name: MoltENSRegistrar
  code: verified
  code_url: https://etherscan.io/address/0xc623a349c0af7ba970d031e0c2538bda6a0de7cb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe3c938c71273bfff7dee21bdd3a8ee1e453bdd1b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the voucher signer with setSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc623a349c0af7ba970d031e0c2538bda6a0de7cb'
  file: src/MoltENSRegistrar.sol
  lines:
  - 148
  - 149
  has: if (recoveredSigner != signer) revert InvalidSignature();
  says: register recovers the voucher's signer with ECDSA and requires it to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: fee
  source: '0xc623a349c0af7ba970d031e0c2538bda6a0de7cb'
  file: src/MoltENSRegistrar.sol
  line: 125
  has: if (msg.value < fee) revert InsufficientPayment();
  says: the caller pays the registration fee with the call
  for:
  - what
  - whose
- id: setsigner
  source: '0xc623a349c0af7ba970d031e0c2538bda6a0de7cb'
  file: src/MoltENSRegistrar.sol
  lines:
  - 207
  - 211
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc623a349c0af7ba970d031e0c2538bda6a0de7cb'
  fn: signer()(address)
  is: '0xc95b759398011501486845fe7859cb15db5029fe'
  says: the stored signer at the block
  for:
  - notes
- id: signer-eoa
  code: '0xc95b759398011501486845fe7859cb15db5029fe'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0xc623a349c0af7ba970d031e0c2538bda6a0de7cb'
  fn: owner()(address)
  is: '0xe3c938c71273bfff7dee21bdd3a8ee1e453bdd1b'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0xe3c938c71273bfff7dee21bdd3a8ee1e453bdd1b'
  is: empty
  says: the owner is a plain account that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xe3c938c71273bfff7dee21bdd3a8ee1e453bdd1b'
  is: 8
  says: the owner has sent transactions
  for:
  - notes
- id: node-owner
  call: '0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401'
  fn: ownerOf(uint256)(address)
  args:
  - '0xf2e4aa28ae0ab9f953bea0fa057564f239196ce7f3e7cd7a62f15f42b7311878'
  is: '0x7f96bcd8819c8131c70a24e0f184f40df896adbd'
  says: the owner of moltbook.eth in the NameWrapper
  for:
  - notes
- id: wrapper-approved
  call: '0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x7f96bcd8819c8131c70a24e0f184f40df896adbd'
  - '0xc623a349c0af7ba970d031e0c2538bda6a0de7cb'
  is: true
  says: the owner of moltbook.eth in the NameWrapper has approved this registrar
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c623a349, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MoltENSRegistrar. register creates a name for a voucher signed by one stored key; the owner, a live
    key, can replace it with setSigner. PQ-17, INFORMATIONAL. A voucher lives one hour, so it is no signature relied
    on later. The refuter agrees; no correction made.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: register requires a voucher recovered to the stored signer; the live owner replaces it with setSigner; fees pass straight through, nothing held."
  claims: "fc37d57f6e8005bb5b61dc645846638a0c5964fc3afb011dc01a6b9418c7100e"
related: []
---

## What happens

This registrar gives out moltbook.eth subnames to callers who pay the fee and present a voucher signed by one stored signer key. If that signer's account takes real code, every voucher is refused; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [register](https://etherscan.io/address/0xc623a349c0af7ba970d031e0c2538bda6a0de7cb#code) recovers the voucher's signer with ECDSA and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0xc623a349c0af7ba970d031e0c2538bda6a0de7cb#code) lets the owner, a plain account, install a new signer key.

## Reviewer notes

### Mechanism

register (lines 118-180) takes the fee, checks the label, deadline and nonce, hashes the caller, label, deadline, nonce, chain id and this address, recovers the signer with OpenZeppelin ECDSA (line 148) and reverts with InvalidSignature unless it equals the stored signer (line 149). It then creates label.moltbook.eth through the NameWrapper, which the parent name's owner has approved for this contract, and splits the fee between partner and treasury. setSigner (lines 207-211) is onlyOwner and replaces the signer. At the block the signer is an account with no code and no transactions, and the owner is an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: register has none (lines 147-149).
- Ruled out: a direct path: no function registers a name without the voucher; the owner can only change signer, fee and treasury (lines 207-230).
- Ruled out: a signature checked after another party relied on it: the voucher is checked in the same call that registers and pays, and nothing is paid or given before; a refused caller keeps its ETH and can ask for a new voucher.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, which forwards all gas.
- Ruled out: a dormant path: the moltbook.eth owner in the NameWrapper has approved this contract at the block, so register can create names.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
