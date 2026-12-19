---
id: contract-000000000e2a-signed-shortcut-lost
format: 2
title: WCHUTES holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000000e2a6d253cb6600944ee34dbfdc347a0'
  code: bytecode
  code_url: https://etherscan.io/address/0x000000000e2a6d253cb6600944ee34dbfdc347a0#code
  proxy_of: '0x420922df51d7b9a77766973a587047cc02483604'
  copies: 15
  family: fd3eee7467021b0b058e6d5d8d88c173
  upgradeable: 'yes'
  admin: '0xb1f6314e32b47d7a9fd208c124095567abc560f5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x420922df51d7b9a77766973a587047cc02483604'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x420922df51d7b9a77766973a587047cc02483604'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: typehash
  bytecode: '0x420922df51d7b9a77766973a587047cc02483604'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash that permit hashes
  for:
  - evidence-1
- id: ecrecover
  bytecode: '0x420922df51d7b9a77766973a587047cc02483604'
  has: 830152606082015282805260015afa1561311f575f5160
  says: the code calls the ecrecover precompile (address 1) with all gas and reads its answer
  for:
  - evidence-1
  - justification
  - what
- id: signer-cmp
  bytecode: '0x420922df51d7b9a77766973a587047cc02483604'
  has: 30b2565b90929192613135565b168181036107ef5761
  says: permit masks the recovered address and jumps to a revert unless it equals the holder
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x420922df51d7b9a77766973a587047cc02483604'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x420922df51d7b9a77766973a587047cc02483604'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-bad-sig
  call: '0x000000000e2a6d253cb6600944ee34dbfdc347a0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e460000000000000000000000006298ffada026829cea870d537f96138896a842ab000000000000000000000000000000000000000000000000000000000000dead'
  says: a permit with a junk signature recovers an address and is refused because it differs from the holder
  for:
  - evidence-1
  - what
- id: approve-call
  call: '0x000000000e2a6d253cb6600944ee34dbfdc347a0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a holder sets its own allowance with a direct call and no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x000000000e2a6d253cb6600944ee34dbfdc347a0'
  fn: totalSupply()(uint256)
  is: '3269999986'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x000000000e2a6d253cb6600944ee34dbfdc347a0'
  fn: symbol()(string)
  is: WCHUTES
  says: the token's symbol is WCHUTES
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WCHUTES (unverified implementation 0x420922df.., bytecode): permit recovers with ECDSA only (all
    gas), no ERC-1271 path, direct approve open; whose and project unestablished; candidate INFORMATIONAL PQ-19;
    refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks pass: permit via ecrecover precompile with signer==holder, no ERC-1271 selectors, direct approve works, junk-signature permit reverts, token in use (supply, WCHUTES)."
  claims: "a4479cd1bf7214e7c0953754438686872313f7e1ff0b9f64c34a98ee9cb1669a"
related: []
---

## What happens

The wrapped Chutes token (WCHUTES) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x420922df51d7b9a77766973a587047cc02483604#code) recovers the signer with ECDSA and requires it to equal the holder; the code holds no ERC-1271 call.
- [approve](https://etherscan.io/address/0x420922df51d7b9a77766973a587047cc02483604#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The implementation's runtime code (unverified, read as bytecode) has the standard OpenZeppelin permit. After the deadline test it increments the holder's nonce, hashes the Permit typehash with the EIP-712 domain, and calls the ecrecover precompile (address 1) with all gas (bytecode offset 12533: PUSH1 1, GAS, STATICCALL). The recovered address is compared with the holder (offset 2010 to 2015); a mismatch reverts with a custom error that names both addresses; a match sets the allowance. Nothing asks the holder's account: no ERC-1271 selector (1626ba7e or 20c13b0b) is in the code, and the only calls in the code are the ecrecover, an ERC-1967 proxiableUUID check in the delayed upgrade, the rescue transfer and the upgrade delegatecall. approve (095ea7b3) is a separate direct function. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so permit refuses it; approve still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and none of the code's calls (ecrecover, proxiableUUID, the rescue transfer, the upgrade delegatecall) asks a signer.
- Ruled out: another signed function: the selector list holds permit only (no delegateBySig, no transferWithAuthorization, no cancelAuthorization); the single ecrecover call site is the one permit reaches.
- Ruled out: an unused copy: totalSupply() is 3,269,999,986 base units at this address, so it is in use; 14 other addresses run the same implementation code and are rows of their own.
- Ruled out: a fixed gas amount: the recovery gets all gas (GAS before STATICCALL), so there is no fixed-gas fault here.
- Ruled out: a rated issue: nothing fails with nobody migrating; the holder's direct approve path stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
