---
id: cyberpunkclones-30f587bc-rotate-signer-before-migrating
format: 2
title: Whitelist mint stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if presale reopens and the signer takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30f587bcae9042825a5ebc2181664039f4f2ad74'
  name: CyberPunkClones
  code: verified
  code_url: https://etherscan.io/address/0x30f587bcae9042825a5ebc2181664039f4f2ad74#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf1e2cf5e69a3a06669c641db3905b56706878c8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the whitelist signer with setWhiteListSigningAddress before that key's account takes real code.
evidence_level: source
checks:
- id: presale
  source: '0x30f587bcae9042825a5ebc2181664039f4f2ad74'
  file: contracts/CyberPunkClones.sol
  lines:
  - 85
  - 96
  has: if(state == Status.PRESALE) {
  says: in presale the mint recovers the signature with ECDSA and requires it to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setstate
  source: '0x30f587bcae9042825a5ebc2181664039f4f2ad74'
  file: contracts/CyberPunkClones.sol
  lines:
  - 118
  - 120
  has: function setSaleState(uint newState) external onlyOwner {
  says: the owner can set the sale state, including presale
  for:
  - justification
  - what
- id: setter
  source: '0x30f587bcae9042825a5ebc2181664039f4f2ad74'
  file: contracts/CyberPunkClones.sol
  lines:
  - 113
  - 115
  has: function setWhiteListSigningAddress(address _signingAddress) external onlyOwner {
  says: the owner can replace the whitelist signer
  for:
  - action
  - justification
- id: owner
  call: '0x30f587bcae9042825a5ebc2181664039f4f2ad74'
  fn: owner()(address)
  is: '0xdf1E2cf5E69a3A06669c641Db3905B56706878c8'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownereoa
  code: '0xdf1e2cf5e69a3a06669c641db3905b56706878c8'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: signer
  call: '0x30f587bcae9042825a5ebc2181664039f4f2ad74'
  fn: whiteListSigningAddress()(address)
  is: '0x369cEc2431b1dA17b6A16625513F304423CC33cA'
  says: the stored whitelist signer at the block
  for:
  - justification
  - what
- id: signereoa
  code: '0x369cec2431b1da17b6a16625513f304423cc33ca'
  is: empty
  says: the signer is an account without code today
  for:
  - what
- id: state
  call: '0x30f587bcae9042825a5ebc2181664039f4f2ad74'
  fn: state()(uint8)
  is: '2'
  says: the sale state is 2, the public sale
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-30f587bc, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Whitelist mint stops if its signer key moves to real code. The sale is in its public state today,
    so no signature is read. If the owner sets presale again, each mint needs a whitelist signature recovered with
    ECDSA. A signer that takes real code stops counting; an EIP-7702 delegation keeps working. Replace the whitelist
    signer with setWhiteListSigningAddress before that key''s account takes real code. INFORMATIONAL PQ-17 (confirmed),
    kept from the old entry. Refuter agree.'
related: []
---

## What happens

The sale is in its public state today, so no signature is read. If the owner sets presale again, each mint needs a whitelist signature recovered with ECDSA. A signer that takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x30f587bcae9042825a5ebc2181664039f4f2ad74#code) recovers the whitelist signature with ECDSA in presale and compares it to the stored signer.

## Reviewer notes

### Mechanism

mint (lines 74-103) recovers an ECDSA signature over the sender's address only when state is PRESALE and requires the result to equal whiteListSigningAddress. In SALE no signature is read. setSaleState (onlyOwner) can move the state back to PRESALE and setWhiteListSigningAddress (onlyOwner) replaces the signer. At the block the state is SALE, the signer is an EOA that has never sent a transaction, and the owner is an EOA with 13 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mint has none (lines 74-103).
- Ruled out: a path closed for good: the owner is a live EOA and setSaleState can reopen presale, so the card states the dormancy.
- Ruled out: a direct path without signature: in presale there is none, in the public state none is needed.
- Ruled out: a rated issue: no gas amount is fixed and the contract holds no ETH; the one recent call (setApprovalForAll) does not touch the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
