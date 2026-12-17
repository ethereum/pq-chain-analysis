---
id: contract-8c0b0b5b-rotate-signer-before-migrating
format: 2
title: CoW order wallet stops approving orders if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set another signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c0b0b5bdc442831e0f2dd0a94c9ac42ec6fdefb'
  name: Contract
  code: verified
  code_url: https://etherscan.io/address/0x8c0b0b5bdc442831e0f2dd0a94c9ac42ec6fdefb#code
  copies: 2
  family: 25cfb4cfef46534e535c6dec7c88a241
  upgradeable: 'no'
  admin: '0x9c6f6731c40562a577218e798a4425474c3ee72a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setAuthorizedSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8c0b0b5bdc442831e0f2dd0a94c9ac42ec6fdefb'
  file: contracts/Contract.sol
  lines:
  - 167
  - 171
  has: address recovered = ecrecover(hash, v, r, s);
  says: isValidSignature recovers the signature with ecrecover and returns the magic value only for authorizedSigner
  for:
  - evidence-1
  - justification
  - what
- id: len65
  source: '0x8c0b0b5bdc442831e0f2dd0a94c9ac42ec6fdefb'
  file: contracts/Contract.sol
  lines:
  - 152
  - 158
  has: if (signature.length != 65) return 0xffffffff;
  says: the ERC-1271 entry point accepts only a 65-byte ECDSA signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8c0b0b5bdc442831e0f2dd0a94c9ac42ec6fdefb'
  file: contracts/Contract.sol
  lines:
  - 175
  - 179
  has: authorizedSigner = newSigner;
  says: setAuthorizedSigner, owner only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x8c0b0b5bdc442831e0f2dd0a94c9ac42ec6fdefb'
  fn: owner()(address)
  is: '0x9c6f6731c40562a577218e798a4425474c3ee72a'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8c0b0b5bdc442831e0f2dd0a94c9ac42ec6fdefb'
  fn: authorizedSigner()(address)
  is: '0x9c6f6731c40562a577218e798a4425474c3ee72a'
  says: the signer at the block is the owner's own account
  for:
  - action
  - justification
  - what
- id: signer-eoa
  code: '0x9c6f6731c40562a577218e798a4425474c3ee72a'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - justification
- id: signer-nonce
  nonce: '0x9c6f6731c40562a577218e798a4425474c3ee72a'
  is: 29
  says: the signer and owner account has sent 29 transactions, so it is live
  for:
  - justification
- id: cow
  source: '0x8c0b0b5bdc442831e0f2dd0a94c9ac42ec6fdefb'
  file: contracts/Contract.sol
  line: 101
  has: GPV2_SETTLEMENT    = 0x9008D19f58AAbD9eD0D60971565AA8510560ab41
  says: the contract is written for CoW Protocol's settlement contract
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
- who: r-8c0b0b5b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: the CoW order wallet approves orders through isValidSignature only with
    a 65-byte ECDSA signature from authorizedSigner (no ERC-1271 fallback); the owner, an account with no code,
    can set another signer first. One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (Contract.sol:152-171) only ecrecovers against stored authorizedSigner; setAuthorizedSigner (175-179) onlyOwner; owner and signer are the same codeless EOA, nonce 29"
  claims: "80bba84e747507a3db9e0f83a2a93c8e97ef3cd3f8469da854babe0b973a2784"
related: []
---

## What happens

This contract owns CoW Protocol orders and approves them through ERC-1271 when one stored key signs them with ECDSA. If that key's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner, today the same key, can replace the signer.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x8c0b0b5bdc442831e0f2dd0a94c9ac42ec6fdefb#code) recovers a 65-byte ECDSA signature and accepts it only from authorizedSigner.
- [setAuthorizedSigner](https://etherscan.io/address/0x8c0b0b5bdc442831e0f2dd0a94c9ac42ec6fdefb#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

CoW's settlement calls isValidSignature(hash, signature) on this contract for orders it owns (Contract.sol lines 152-172). The function requires a 65-byte signature, recovers it with ecrecover and returns the ERC-1271 magic value only when the recovered address equals the stored authorizedSigner. There is no ERC-1271 or code branch for a signer that has real code, so under EIP-8151 such a signer recovers nothing and every order is refused. setAuthorizedSigner (lines 175-179) is onlyOwner; owner is immutable and checked as msg.sender, so the owner can still call it after its own account takes real code. At the block owner and authorizedSigner are the same account, an EOA with no code and 29 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only runs ecrecover and compares with authorizedSigner (lines 158-171).
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, with no gas constant in the source (line 167).
- Ruled out: a dead owner or unset key: owner() and authorizedSigner() return the same EOA, with no code and nonce 29 at the block.
- Ruled out: a signature another party relies on: the orders are this contract's own and their signer is its owner, so this is a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
