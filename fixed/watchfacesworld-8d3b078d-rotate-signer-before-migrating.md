---
id: watchfacesworld-8d3b078d-rotate-signer-before-migrating
format: 2
title: 'WatchfacesWorld: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No signing key is set. If the owner sets one, a key with real code breaks mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d3b078d9d9697a8624d4b32743b02d270334af1'
  name: WatchfacesWorld
  code: verified
  code_url: https://etherscan.io/address/0x8d3b078d9d9697a8624d4b32743b02d270334af1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0252bd3c653fdf20a48aa4cb021d8b58d2ae302e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8d3b078d9d9697a8624d4b32743b02d270334af1'
  file: contracts/EIP712Signing.sol
  line: 86
  has: address recoveredAddress = digest.recover(_signature);
  says: requireValidSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8d3b078d9d9697a8624d4b32743b02d270334af1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8d3b078d9d9697a8624d4b32743b02d270334af1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8d3b078d9d9697a8624d4b32743b02d270334af1'
  file: contracts/EIP712Signing.sol
  line: 87
  has: require(recoveredAddress == signingKey, 'Invalid Signature');
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8d3b078d9d9697a8624d4b32743b02d270334af1'
  file: contracts/EIP712Signing.sol
  line: 28
  has: function setSigningAddress
  says: setSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xa9dd4ba20f98df979a0b68850771e989053532ed'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: key-condition
  source: '0x8d3b078d9d9697a8624d4b32743b02d270334af1'
  file: 'contracts/EIP712Signing.sol'
  line: 44
  has: 'require(signingKey != address(0), ''Minting not available'');'
  says: 'A mint is refused while the signing key is zero'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: key-zero
  storage: '0x8d3b078d9d9697a8624d4b32743b02d270334af1'
  slot: 7
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'The signing key is zero at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply
  call: '0x8d3b078d9d9697a8624d4b32743b02d270334af1'
  fn: 'totalSupply()(uint256)'
  is: 363
  says: 'The supply is under the mint cap'
  for:
  - notes
- id: owner
  call: '0x8d3b078d9d9697a8624d4b32743b02d270334af1'
  fn: 'owner()(address)'
  is: '0x0252bd3c653fdf20a48aa4cb021d8b58d2ae302e'
  says: 'The owner can set the signing key'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x0252bd3c653fdf20a48aa4cb021d8b58d2ae302e'
  is: 'contract'
  says: 'The owner is a contract'
  for:
  - evidence-3
  - notes
- id: owner-threshold
  call: '0x0252bd3c653fdf20a48aa4cb021d8b58d2ae302e'
  fn: 'getThreshold()(uint256)'
  is: 1
  says: 'The owner multisig needs one signature'
  for:
  - evidence-3
  - notes
- id: owner-safe-nonce
  call: '0x0252bd3c653fdf20a48aa4cb021d8b58d2ae302e'
  fn: 'nonce()(uint256)'
  is: 3
  says: 'The owner multisig has executed transactions'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requireValidSignature (EIP712Signing.sol:86-87) checks signingKey, zero at slot 7; owner Safe (threshold 1) can setSigningAddress (:28); no 1271"
  claims: "f5b0f1daf376b422b4f3aafd0fffb32ec8aaaa9a3c2b8a5ab4fee1a3e19f2c38"
related: []
---

## What happens

WatchfacesWorld's mint, its only signed function, is dormant: the signing key is unset. The owner can set one; then mints need that key's ECDSA signature, and fail if its account takes real code. EIP-7702 delegations still work. The owner can replace the key first.

## Evidence

- [mint](https://etherscan.io/address/0x8d3b078d9d9697a8624d4b32743b02d270334af1#code) is refused while the signing key is zero, then checks an ECDSA signature against it.
- [setSigningAddress](https://etherscan.io/address/0x8d3b078d9d9697a8624d4b32743b02d270334af1#code) sets the signing key; only the owner can call it.
- The signing key is zero; the owner is [0x0252…302e](https://etherscan.io/address/0x0252bd3c653fdf20a48aa4cb021d8b58d2ae302e), a multisig contract.

## Reviewer notes

### Mechanism

requireValidSignature (contracts/EIP712Signing.sol, line 36) recovers a signer on line 86 and tests it on line 87 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigningAddress (contracts/EIP712Signing.sol, line 28) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: signingKey (slot 7) is zero and requireValidSignature (EIP712Signing.sol line 44) refuses it; totalSupply() is 363, under mint's cap of 3,600. The owner, a Safe-style multisig with threshold 1 and Safe nonce 3, can set a key with setSigningAddress (line 28); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the unset signing key and the owner's setSigningAddress that sets it; migration notice and rating stand.
