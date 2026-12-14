---
id: beclab-9dad5425-rotate-signer-before-migrating
format: 2
title: 'BECLab: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: A signer with real code is refused; a role holder can replace the signer first. The gas failure is a related card.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  name: BECLab
  code: verified
  code_url: https://etherscan.io/address/0x9dad54257bb4d1acfc6be53787b2fff1f49f8816#code
  copies: 1
  admin: '0x915c8d4efa22c05bc0d63408bbf06ecac5fb181e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setAllowlistSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  file: contracts/BECLab.sol
  line: 278
  has: address recoveredAddress = digest.recover(_signature);
  says: validateVariationSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  file: contracts/BECLab.sol
  line: 279
  has: return recoveredAddress == allowlistSigningKey;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  file: contracts/BECLab.sol
  line: 601
  has: function setAllowlistSigningAddress(address newSigningKey) public onlyRole(GENETICIST)
  says: setAllowlistSigningAddress changes the signer and only a GENETICIST role holder can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xf3f95f496281f1a05ec5b1cac3ce9adc5c9f6e9e'
  is: empty
  says: the signer kept in storage is an account without code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: enabled
  call: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  fn: isEnabled()(bool)
  is: true
  says: naming is enabled at the block
  for:
  - what
  - notes
- id: signing-key
  storage: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  slot: '0x2'
  is: '0x000000000000000000000000f3f95f496281f1a05ec5b1cac3ce9adc5c9f6e9e'
  says: the signing key at the block is 0xf3f9…6e9e
  for:
  - evidence-3
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateVariationSignature (BECLab.sol:278-279) compares ECDSA recovery to stored allowlistSigningKey (slot 2, no code, no 1271); setter is GENETICIST-only; enabled true, key set: live."
  claims: "ca712a47fa532c3250fd15353c79b92e6378ea75ed736473a28f250d3cd4699c"
related:
- beclab-9dad5425-sender-gas-limits
---

## What happens

BECLab checks an ECDSA signature in validateVariationSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused. setAllowlistSigningAddress changes the signer. Naming is enabled at the block.

## Evidence

- [validateVariationSignature](https://etherscan.io/address/0x9dad54257bb4d1acfc6be53787b2fff1f49f8816#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAllowlistSigningAddress](https://etherscan.io/address/0x9dad54257bb4d1acfc6be53787b2fff1f49f8816#code) changes the signer (through _setAllowlistSigningAddress); only a role holder can call it.
- The signer it keeps in [storage](https://etherscan.io/address/0x9dad54257bb4d1acfc6be53787b2fff1f49f8816#readContract) is [0xf3f9…6e9e](https://etherscan.io/address/0xf3f95f496281f1a05ec5b1cac3ce9adc5c9f6e9e), an account without code.

## Reviewer notes

### Mechanism

validateVariationSignature (contracts/BECLab.sol, line 250) recovers a signer on line 278 and tests it on line 279 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. _setAllowlistSigningAddress (contracts/eip712/EIP712.sol, line 75) writes it, called by setAllowlistSigningAddress. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Live: isEnabled() is true at the block (check enabled), and the signer kept in storage has no code (checks signing-key, signer-code).
- A real naming call sent with its own gas limit fails under EIP-8151 whoever signs: that is the related card beclab-9dad5425-sender-gas-limits (PQ-18); this card covers only the signer's account taking real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: #1967: dropped two wrong claims ("nothing breaks unless a signer moves" in the justification; an EIP-7702 delegation keeps working, in What happens and Mechanism): a real naming call runs out of gas under EIP-8151 with nobody migrating, and also with the signer delegated, which the related card shows; added the live state and the role guard check; rating INFORMATIONAL unchanged.
