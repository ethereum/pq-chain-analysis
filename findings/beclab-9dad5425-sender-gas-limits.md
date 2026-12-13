---
id: beclab-9dad5425-sender-gas-limits
format: 2
title: Black Eyed Creatures naming calls sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the recovery gets all remaining gas, so a new gas estimate fixes it.'
category: breaks-at-activation
pattern: PQ-18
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
action: Re-estimate the gas limit of setVariationName and setFamilyName calls after EIP-8151 activates.
evidence_level: executed
checks:
- id: var-fn
  source: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  file: contracts/BECLab.sol
  lines:
  - 202
  - 221
  has: if (msg.sender != coreContract.ownerOf(_ambassadorIds[i])) revert BECInvalidOwner(msg.sender, _ambassadorIds[i]);
  says: setVariationName is called by the owner of the three ambassador creatures
  for:
  - what
- id: var-recover
  source: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  file: contracts/BECLab.sol
  line: 278
  has: address recoveredAddress = digest.recover(_signature);
  says: the variation name's signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: var-compare
  source: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  file: contracts/BECLab.sol
  line: 279
  has: return recoveredAddress == allowlistSigningKey;
  says: the recovered address is compared with the stored signing key
  for:
  - evidence-1
  - what
- id: fam-recover
  source: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  file: contracts/BECLab.sol
  lines:
  - 520
  - 521
  has: return recoveredAddress == allowlistSigningKey;
  says: setFamilyName's signature is recovered and compared the same way
  for:
  - action
  - what
- id: signing-key
  storage: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  slot: '0x2'
  is: '0x000000000000000000000000f3f95f496281f1a05ec5b1cac3ce9adc5c9f6e9e'
  says: the signing key at the block is the address recovered in the replayed transaction
  for:
  - what
- id: ec-gas
  bytecode: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  has: 60015afa
  says: the recovery is a STATICCALL to address 1 given GAS, not a fixed amount
  for:
  - evidence-1
  - justification
  - what
- id: enabled
  call: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  fn: isEnabled()(bool)
  is: true
  says: naming is enabled at the block
  for:
  - what
- id: tx-ok
  tx: '0x1809f3ec2792821d5ed4274a3bde0e854f11556d9f0b6d8bdb63e688803a8f6d'
  to: '0x9dad54257bb4d1acfc6be53787b2fff1f49f8816'
  ok: true
  says: the naming call was sent straight here and succeeded
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0x1809f3ec2792821d5ed4274a3bde0e854f11556d9f0b6d8bdb63e688803a8f6d'
  run: today
  ok: true
  says: the call replays as sent under today's rules
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0x1809f3ec2792821d5ed4274a3bde0e854f11556d9f0b6d8bdb63e688803a8f6d'
  run: eip8151
  ok: false
  says: the same call fails under EIP-8151 alone
  for:
  - action
  - evidence-2
  - what
- id: replay-delegated
  replay: '0x1809f3ec2792821d5ed4274a3bde0e854f11556d9f0b6d8bdb63e688803a8f6d'
  run: eip8151_signer_delegated
  ok: false
  says: it fails the same way with the signer delegated, so the gas limit decides it
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9dad5425, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BECLab''s setVariationName and setFamilyName recover the team signing key''s EIP-712 signature with
    all remaining gas; a real setVariationName call (gas limit 170,094, used 167,597) runs out of gas under EIP-8151
    on its sender''s limit: PQ-18, LOW, fixed by re-estimating gas. Refuter agreed. Reader''s correction: added
    the open question that no eip8151_more_gas replay exists, so the card stays a candidate as AUTHOR.md asks.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BECLab.sol 278-279 recovers with ECDSA (all gas, 60015afa); tx 0x1809 used 167,597 of 170,094 and its replay runs out of gas under EIP-8151"
  claims: "bb4d0a1da5aa07fec21a4133a35a5a828a72a6a35bba05b13a8f2c547e3eb53c"
related: []
---

## What happens

BECLab lets a creature owner name a variation or family when the team's signing key signed the name; the recovery has no fixed gas amount. Naming is enabled. A real naming call sent here succeeds, and runs out of gas under EIP-8151 on its sender's gas limit.

## Evidence

- [setVariationName](https://etherscan.io/address/0x9dad54257bb4d1acfc6be53787b2fff1f49f8816#code) checks the signature with ECDSA, which gives the precompile all remaining gas.
- [A real naming call](https://etherscan.io/tx/0x1809f3ec2792821d5ed4274a3bde0e854f11556d9f0b6d8bdb63e688803a8f6d) succeeds as sent and runs out of gas when replayed under EIP-8151.

## Reviewer notes

### Mechanism

setVariationName (BECLab.sol lines 202-237) requires enabled, then validateVariationSignature (lines 250-280) builds an EIP-712 digest including msg.sender, recovers it with OpenZeppelin ECDSA.recover and compares it with allowlistSigningKey (storage slot 2, 0xf3f95f496281f1a05ec5b1cac3ce9adc5c9f6e9e at the block, no code). setFamilyName (lines 455-522) does the same. The runtime code calls address 1 with STATICCALL given GAS (PUSH1 1 GAS STATICCALL), so no gas amount is fixed. Transaction 0x1809f3ec (block 26,343,531, selector 0x80091c35 = setVariationName) from 0x92d45b80628aae5eeca6b546514730bb24d0f5d5 (no code) had a gas limit of 170,094 and used 167,597. The replay's today run succeeds with 167,597; the eip8151 run fails with OutOfGasError having used all 170,094; the eip8151_signer_delegated run fails the same way, so the sender's gas limit decides it, not the signer's account. The dossier has no eip8151_more_gas run, so that more gas fixes it rests on the recovery being given all remaining gas; the card stays a candidate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the only call to address 1 in the runtime code is given GAS (bytecode 60015afa), not a constant.
- Ruled out: a signer-side cause: the eip8151_signer_delegated run fails with the same OutOfGasError and gas used as the plain eip8151 run.
- Ruled out: the signing key moving to real code is a separate migration notice on this address (row signed-shortcut-lost), handled by another author; it is not folded in here.
- Ruled out: no eip8151_more_gas replay exists for this transaction, so no figure for the extra gas is given.

### Questions

- The study has no eip8151_more_gas replay of this transaction: does it succeed under EIP-8151 with a higher gas limit? Until one runs, that a new gas estimate fixes it rests on the recovery being given all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
