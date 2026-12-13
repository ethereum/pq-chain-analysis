---
id: contract-0c1f8536-fixed-signer
format: 2
title: Maker wallet's signature validator stops if its fixed key takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the one key fixed in its code takes real code; the wallet's admin can then switch validators.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c1f853649bb66c14864d73f1e3b616ff0ef43d1'
  code: decompiled
  code_url: code/0xbe00020957c2135f9e28cf840eaa1f5feca412fa4f81ba9eaff23a14a012d2b1.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11547
impact: liveness
action: Point the maker wallet at a validator with a new key, via setZeroExValidation, before key 0x6904…6e24 takes
  real code.
evidence_level: bytecode
checks:
- id: cmp1
  bytecode: '0x0c1f853649bb66c14864d73f1e3b616ff0ef43d1'
  has: 5b6001600160a01b031673690441f9b0b8cc61fa1dc8b56c23504b6f536e246001600160a01b03161461021357
  says: the recovered address is compared with the constant 0x6904…6e24 written in the code
  for:
  - evidence-1
  - justification
  - what
- id: cmp2
  bytecode: '0x0c1f853649bb66c14864d73f1e3b616ff0ef43d1'
  has: 5b6001600160a01b031673690441f9b0b8cc61fa1dc8b56c23504b6f536e246001600160a01b0316146102da57
  says: the second signature path compares with the same constant
  for:
  - what
- id: mmp
  bytecode: '0x0c1f853649bb66c14864d73f1e3b616ff0ef43d1'
  has: 74494e56414c49445f4d4d505f5349474e4154555245
  says: a mismatch reverts with INVALID_MMP_SIGNATURE
  for:
  - evidence-1
- id: ec1
  bytecode: '0x0c1f853649bb66c14864d73f1e3b616ff0ef43d1'
  has: 60019261011280840193601f198301929081900390910190855afa15
  says: the recovery is a static call to precompile 1 with all remaining gas
  for:
  - what
- id: no-proxy
  storage: '0x0c1f853649bb66c14864d73f1e3b616ff0ef43d1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: wallet-uses
  storage: '0x724c1cb224a93f352abd6eef79aa1044a1acffd4'
  slot: '0xe'
  is: '0x0000000000000000000000000c1f853649bb66c14864d73f1e3b616ff0ef43d1'
  says: the maker wallet stores this validator in slot 14
  for:
  - action
  - evidence-2
  - what
- id: wallet-asks
  bytecode: '0x724c1cb224a93f352abd6eef79aa1044a1acffd4'
  has: 5b600e5460408051630b135d3f60e11b
  says: the wallet loads slot 14 and calls isValidSignature on it
  for:
  - what
- id: setter
  selector: '0x724c1cb224a93f352abd6eef79aa1044a1acffd4'
  fn: setZeroExValidation(address)
  says: the wallet has setZeroExValidation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  bytecode: '0x724c1cb224a93f352abd6eef79aa1044a1acffd4'
  has: 5b6000546001600160a01b0316331461122057
  says: setZeroExValidation requires the caller to be the address in slot 0
  for:
  - action
  - evidence-2
  - what
- id: store
  bytecode: '0x724c1cb224a93f352abd6eef79aa1044a1acffd4'
  has: 5b600e80546001600160a01b0319166001600160a01b039290921691909117905556
  says: setZeroExValidation then writes the new validator into slot 14
  for:
  - action
  - evidence-1
  - evidence-2
- id: slot0
  storage: '0x724c1cb224a93f352abd6eef79aa1044a1acffd4'
  slot: '0x0'
  is: '0x000000000000000000000000ead36b75004d7a89e09abfc337e5c0597f21e70f'
  says: slot 0, which the setter's guard compares with the caller, holds the admin contract
  for:
  - action
  - evidence-1
  - evidence-2
- id: admin
  call: '0x724c1cb224a93f352abd6eef79aa1044a1acffd4'
  fn: admin()(address)
  is: '0xEAD36b75004d7a89E09aBfC337e5c0597f21e70f'
  says: the wallet's admin at the block
  for:
  - action
  - evidence-2
- id: admin-code
  code: '0xead36b75004d7a89e09abfc337e5c0597f21e70f'
  is: contract
  says: the admin is a contract
  for:
  - notes
- id: signer-key
  code: '0x690441f9b0b8cc61fa1dc8b56c23504b6f536e24'
  is: empty
  says: the fixed key has no code at the block
  for:
  - notes
- id: replay-ok
  replay: '0xbc6f87c9e15b03daa41571d5e276f64e8322508a94987be7a76614df183a5693'
  run: eip8151
  ok: true
  says: a real transaction through this validator succeeds under EIP-8151 with nobody migrating
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c1f8536-x, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A 0x order validator (unverified) whose key 0x6904…6e24 is written into its code: both signature
    paths revert unless ECDSA recovers that key. The maker wallet''s admin contract can point the wallet at a new
    validator through setZeroExValidation once two live keys act. Nothing breaks under EIP-8151 alone (both replays
    succeed). A PQ-17 migration notice, INFORMATIONAL (was LOW); a candidate on bytecode evidence. The refuter agreed;
    no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both isValidSignature paths compare ecrecover (precompile 1) with constant 0x6904\u20266e24 (0x1ac, 0x26b); wallet slot 14 holds it, setZeroExValidation is guarded by slot 0"
  claims: "91ca63e7e43989d33c7d2325ffc63ede4d28c31d8568fc22137ac5e488a5b9cd"
related: []
---

## What happens

This contract answers a maker wallet's signature checks. It accepts a signature only if ECDSA recovers one key fixed in its code. If that key's account takes real code, every check fails until the wallet's admin sets a new validator. An EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x0c1f853649bb66c14864d73f1e3b616ff0ef43d1#code) compares the recovered signer with the constant 0x6904…6e24 and reverts with INVALID_MMP_SIGNATURE otherwise.
- The [maker wallet](https://etherscan.io/address/0x724c1cb224a93f352abd6eef79aa1044a1acffd4#code) stores this validator; setZeroExValidation, open only to its admin, replaces it.

## Reviewer notes

### Mechanism

Both signature paths of isValidSignature (0x1626ba7e) recover the signer with the ecrecover precompile, forwarding all remaining gas, and compare it with the constant 0x690441f9…6e24 pushed in the code (offsets 0x1ac and 0x26b); a mismatch reverts with INVALID_MMP_SIGNATURE or INVALID_COMMON_SIGNATURE. The contract is not a proxy and has no storage of its own, so the key cannot change here. The maker wallet 0x724c1cb2…ffd4 stores this address in slot 14 and its own isValidSignature forwards to it (offset 0xf4c). setZeroExValidation (0x2e46b284) writes slot 14 after requiring caller == slot 0, which holds the admin 0xead36b75…e70f, a contract. The key 0x6904…6e24 has no code and nonce 0 at the block: it signs off chain only and is presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: both precompile calls pass GAS (all remaining gas); the replay of 0x60222fbf… and 0xbc6f87c9… under EIP-8151 alone succeeds.
- Ruled out: an ERC-1271 path for a signer with code: the validator makes no call other than the two precompile calls.
- Ruled out: a key replaceable in this contract: the key is a code constant, the EIP-1967 slot is empty and the tool reads it as not upgradeable; the fix goes through the wallet's slot 14.
- Ruled out: citing the eip8151_signer_code replay of 0xbc6f87c9… as proof of failure: the aggregator transaction still succeeds with less gas, so it shows nothing about this check.

### Questions

- Who holds the key 0x690441f9b0b8cc61fa1dc8b56c23504b6f536e24, and can the admin contract 0xead36b75004d7a89e09abfc337e5c0597f21e70f make the setZeroExValidation call?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
