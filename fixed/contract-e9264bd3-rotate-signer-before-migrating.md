---
id: contract-e9264bd3-rotate-signer-before-migrating
format: 2
title: Fishing Story Rod backend signer must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Its signer stops counting once its account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9264bd3fe05d28d8c522c99bc208637a172d39e'
  code: bytecode
  code_url: https://etherscan.io/address/0xe9264bd3fe05d28d8c522c99bc208637a172d39e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xca58f7b3b06533b0b065caa1229cb1c552ae8168'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setBackendSigner from the owner account to replace the backend signer key before that key's account
  takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xe9264bd3fe05d28d8c522c99bc208637a172d39e'
  fn: name()(string)
  is: Fishing Story Rod
  says: the contract calls itself Fishing Story Rod
  for:
  - what
- id: signer
  call: '0xe9264bd3fe05d28d8c522c99bc208637a172d39e'
  fn: backendSigner()(address)
  is: '0xA500f454508806f216ACb651f2cb1F1F15C101E0'
  says: a backend signer key is stored in the contract
  for:
  - evidence-1
  - what
- id: cmp1
  bytecode: '0xe9264bd3fe05d28d8c522c99bc208637a172d39e'
  has: 600d5460
  says: the first signed function loads storage slot 13, the backend signer
  for:
  - evidence-1
  - justification
  - what
- id: cmp2
  bytecode: '0xe9264bd3fe05d28d8c522c99bc208637a172d39e'
  has: 5b6001600160a01b03161461167b57
  says: the second signed function compares the recovered address with the stored one and jumps to a revert when
    they differ
  for:
  - evidence-1
  - justification
  - what
- id: ecgas
  bytecode: '0xe9264bd3fe05d28d8c522c99bc208637a172d39e'
  has: 855afa158015612dd6573d
  says: the recovery is a STATICCALL with all gas forwarded, reverting if the call fails
  for:
  - what
- id: zero
  bytecode: '0xe9264bd3fe05d28d8c522c99bc208637a172d39e'
  has: 6001600160a01b038116612e0157
  says: the recover helper branches on a zero recovered address
  for:
  - what
- id: invsig
  selector: '0xe9264bd3fe05d28d8c522c99bc208637a172d39e'
  fn: ECDSAInvalidSignature()
  says: the code carries the invalid-signature error that a zero result ends in
  for:
  - what
- id: no1271
  selector: '0xe9264bd3fe05d28d8c522c99bc208637a172d39e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - what
- id: no1271b
  selector: '0xe9264bd3fe05d28d8c522c99bc208637a172d39e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - what
- id: sel-set
  selector: '0xe9264bd3fe05d28d8c522c99bc208637a172d39e'
  fn: setBackendSigner(address)
  says: setBackendSigner is a function of the contract
  for:
  - action
- id: setter
  bytecode: '0xe9264bd3fe05d28d8c522c99bc208637a172d39e'
  has: 5b6112a2612569565b6001600160a01b0381166112c9
  says: setBackendSigner calls the owner check first, then rejects the zero address, then writes slot 13
  for:
  - action
  - evidence-2
  - justification
- id: ownerguard
  bytecode: '0xe9264bd3fe05d28d8c522c99bc208637a172d39e'
  has: 5b6009546001600160a01b0316331461132e57
  says: the owner check compares the caller with the address in slot 9
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe9264bd3fe05d28d8c522c99bc208637a172d39e'
  fn: owner()(address)
  is: '0xCA58f7B3B06533b0b065caA1229cB1c552aE8168'
  says: the owner is 0xca58f7b3b06533b0b065caa1229cb1c552ae8168
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xca58f7b3b06533b0b065caa1229cb1c552ae8168'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e9264bd3, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Fishing Story Rod backend signer must be replaced before it takes real code. Fishing Story Rod (ROD)
    has two functions that check a signature against a backend signer key stored in the contract. If that signer''s
    account takes real code, its signatures stop counting and both functions revert; an EIP-7702 delegation keeps
    working. Call setBackendSigner from the owner account to replace the backend signer key before that key''s account
    INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Fishing Story Rod (ROD) has two functions that check a signature against a backend signer key stored in the contract. If that signer's account takes real code, its signatures stop counting and both functions revert; an EIP-7702 delegation keeps working.

## Evidence

- [The bytecode](https://etherscan.io/address/0xe9264bd3fe05d28d8c522c99bc208637a172d39e#code) compares the recovered address with the stored backend signer in two functions.
- The backend signer is set by an owner-only function; the [owner](https://etherscan.io/address/0xca58f7b3b06533b0b065caa1229cb1c552ae8168) is an account with no code.

## Reviewer notes

### Mechanism

Bytecode only (unverified). Two external functions (selectors 0x0fd8dafc, via helper at 0x0eeb, and 0x454d4a29, via helper at 0x1603) build an Ethereum-signed-message hash over (chain id, this address, arguments, a deadline), call the OpenZeppelin-style ECDSA recover helper at 0x24a8 and revert with 0x8baa579f unless the result equals the address in storage slot 13 (backendSigner). The helper calls ecrecover with all gas (GAS, STATICCALL to address 1) and reverts with ECDSAInvalidSignature when the result is the zero address; under EIP-8151 a signer with real code gives empty output, read as zero [INFERENCE from the scratch memory being zeroed before the call]. setBackendSigner (0x36f95670) requires the caller to equal the owner in slot 9 and a non-zero address, then writes slot 13. The signer account has code 0x and nonce 0 at the block (never sent a transaction), the owner has nonce 13 and no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: neither isValidSignature selector is in the code, and the only STATICCALL goes to address 1.
- Ruled out: a fixed-gas recovery: the call forwards all gas (GAS before STATICCALL), so no gas amount is fixed.
- Ruled out: key unset: backendSigner() returns a non-zero address at the block.
- Ruled out: owner unable to act: owner() is an account with no code and 13 sent transactions; the setter is owner-only.
- Ruled out: what the two signed functions do (names, effects, whether another path does the same act without a signature) is not read: the code is unverified, so the card makes no claim about it. The only call in the last 90 days (0x91e9bfda..., block 25882269) is setApprovalForAll and did not use the signature path.

### Questions

- The contract is unverified: the names and purpose of selectors 0x0fd8dafc and 0x454d4a29, and whether another path does the same act without a backend signature, are not established; a verified source would settle them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
