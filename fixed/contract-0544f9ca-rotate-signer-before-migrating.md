---
id: contract-0544f9ca-rotate-signer-before-migrating
format: 2
title: Wallet key holder must add a new key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the wallet's single key moves to real code; a signed call can add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0544f9caa95d5ee83bad3d49b4e3fd47dfc915a5'
  code: bytecode
  code_url: https://etherscan.io/address/0x0544f9caa95d5ee83bad3d49b4e3fd47dfc915a5#code
  proxy_of: '0x2150cc045c921f4de47380e1796bcb2438d88e4c'
  copies: 56
  family: fec32c931b967cb0c5d4ee213f4c50a3
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Add a new key with addKey and remove the old one by a signed call before moving the key's account to real
  code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x2150cc045c921f4de47380e1796bcb2438d88e4c'
  has: 4e6f7420656e6f756768207369676e617475726573
  says: the signed-execution path carries the 'Not enough signatures' check before recovering each signature
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0x2150cc045c921f4de47380e1796bcb2438d88e4c'
  has: 53656e646572206e6f74207065726d697373696f6e6564
  says: key setters revert with 'Sender not permissioned' unless the wallet calls itself
  for:
  - action
  - evidence-1
  - justification
- id: addkey
  selector: '0x2150cc045c921f4de47380e1796bcb2438d88e4c'
  fn: addKey(address)
  says: the code has addKey
  for:
  - action
  - evidence-1
  - justification
- id: removekey
  selector: '0x2150cc045c921f4de47380e1796bcb2438d88e4c'
  fn: removeKey(address)
  says: the code has removeKey
  for:
  - action
- id: req
  call: '0x0544f9caa95d5ee83bad3d49b4e3fd47dfc915a5'
  fn: requiredSignatures()(uint256)
  is: '1'
  says: one signature is required
  for:
  - justification
  - what
- id: keycount
  call: '0x0544f9caa95d5ee83bad3d49b4e3fd47dfc915a5'
  data: '0xfac750e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet holds one key
  for:
  - what
- id: onekey
  call: '0x0544f9caa95d5ee83bad3d49b4e3fd47dfc915a5'
  fn: keyExist(address)(bool)
  args:
  - '0xde838137f446f3bc17c9310f6fbdb7294c617ebe'
  is: 'true'
  says: 0xde83…7ebe is a stored key
  for:
  - justification
  - what
- id: keycode
  code: '0xde838137f446f3bc17c9310f6fbdb7294c617ebe'
  is: empty
  says: the key's account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0544f9ca, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: One-key wallet proxy (implementation 0x2150cc04, unverified): the signed execute (0xa9cf197e)
    and isValidSignature compare the recovered address with the stored keys (a non-key''s signature is refused),
    and only the signed execute moves value, so a key that moves to real code locks the wallet (funds-locked); addKey
    then removeKey through a signed call rotates it (the new key must have no code). Re-rated from LOW to INFORMATIONAL
    PQ-17. Stays a candidate (decompiled). The refuter agreed and answered the author''s questions.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass and the card's claims hold: one stored ECDSA key with threshold 1, key changes only via signed self-calls, so it is an INFORMATIONAL PQ-17 migration notice with funds-locked impact for the ETH it holds. Its open questions correctly keep it a candidate."
  claims: "2df12f95aab1e6b2c2ca00590d00f892f18b52e77d0153ce94cf3f6c085c0794"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the key''s signature submits the signed execution after calling the key''s account first, whose code vouches for it; the key is replaceable through a signed addKey and removeKey before or after the migration, and execute is a general call, so nothing else locks'
related: []
---

## What happens

This wallet acts on calls signed with ECDSA by its stored keys; it holds one key and needs one signature. If that key's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet's code](https://etherscan.io/address/0x2150cc045c921f4de47380e1796bcb2438d88e4c#code) recovers signatures with ecrecover and changes keys only through calls from the wallet itself.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code. Decompiled, selector 0xa9cf197e requires at least requiredSignatures x 65 bytes of signatures, recovers each with ecrecover (v 27, low s) and executes the call. addKey(address) and removeKey(address) revert with 'Sender not permissioned' unless the caller is the wallet itself, so keys change only through a signed execution. addKey refuses an address with code ('Contract cannot be a key'). At the block requiredSignatures and the key count are 1, and the key 0xde838137f446f3bc17c9310f6fbdb7294c617ebe is set and has no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 56 addresses run this code.
- Ruled out: an ERC-1271 path for keys with code: addKey refuses keys with code; the selector 0x20c13b0b answers for the wallet itself, not for its keys.
- Ruled out: a direct call by the key holder: no public execute function without signatures is in the selector list; key and threshold setters require the wallet itself as caller.
- Ruled out: a fixed gas for the recovery: the scanner lists no gas constant for this code (dossier scan.codes ec_gas_const null).

### Questions

- The decompiler output stops after the ecrecover: confirm from the bytecode that the recovered address is compared with the stored keys map, and that the wallet has no other exit for its ETH.
- Who can call upgradeTo on the proxy (the EIP-1967 admin slot is zero at the block)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
