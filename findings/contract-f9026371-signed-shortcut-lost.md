---
id: contract-f9026371-signed-shortcut-lost
format: 2
title: Hydrogens holders whose accounts take real code lose signed delegation
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves to real code, and that holder can still call delegate itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  code: bytecode
  code_url: https://etherscan.io/address/0xf9026371e12f9ab81e8c7730d4abfeb234f95932#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbc6339a0227dd17eb4a9941cca2d2764c73310d8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders that delegateBySig stops for accounts with real code; they can set a delegate by calling delegate.
evidence_level: bytecode
checks:
- id: name
  call: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  fn: name()(string)
  is: Hydrogens
  says: the token's name is Hydrogens
  for:
  - what
- id: symbol
  call: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  fn: symbol()(string)
  is: H
  says: the token's symbol is H
  for:
  - what
- id: typehash
  call: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  fn: DELEGATION_TYPEHASH()(bytes32)
  is: '0xe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf'
  says: the signed message is Delegation(address delegatee,uint256 nonce,uint256 expiry)
  for:
  - what
- id: sel-dbs
  selector: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: str-sig
  bytecode: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  has: 446f6d3a3a64656c656761746542795369673a20696e76616c6964207369676e
  says: 'the code holds the revert text ''Dom::delegateBySig: invalid sign(ature)'''
  for:
  - evidence-1
- id: str-nonce
  bytecode: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  has: 446f6d3a3a64656c656761746542795369673a20696e76616c6964206e6f6e63
  says: 'the code holds the revert text ''Dom::delegateBySig: invalid nonc(e)'''
  for:
  - evidence-1
- id: str-exp
  bytecode: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  has: 446f6d3a3a64656c656761746542795369673a207369676e6174757265206578
  says: 'the code holds the revert text ''Dom::delegateBySig: signature ex(pired)'''
  for:
  - evidence-1
- id: badsig
  call: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'Dom::delegateBySig: invalid signature'
  says: 'a signature that recovers no address is refused: the signer comes from ECDSA recovery'
  for:
  - evidence-1
  - justification
  - what
- id: signed-ok
  call: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c5acd2b3c060b1521a9951e8a6e7940b2783debbcd5dbc3ed3f9e48b7cb559b7e66be232a63406f499b6c4cac0238bb9f59dea0cb8b0970c6dd5c6f09f6877423'
  is: 0x
  says: delegateBySig signed by a fresh key (0x70De2d9BC75427938774F44Bd9E60591ED9536B8, nonce 0, far deadline)
    succeeds at the block
  for:
  - what
- id: expired
  call: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0cb265fd8c67535eec40eb074a58b145d844c8454c0dc921a09c2ca454da5a7304bcde72ff50147322ca1710d2174090798307c9e79992c7b20fd7f697c4328f'
  reverts_with: 'Dom::delegateBySig: signature expired'
  says: 'the same key''s valid signature with deadline 0 is refused as expired: the deadline guards the path'
  for:
  - what
- id: direct
  call: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x70De2d9BC75427938774F44Bd9E60591ED9536B8'
  is: 0x
  says: delegate called directly by an account, with no signature, succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  selector: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: gas
  bytecode: '0xf9026371e12f9ab81e8c7730d4abfeb234f95932'
  has: 5afa
  says: the recovery call forwards all remaining gas (GAS then STATICCALL)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f9026371, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Hydrogens (H) token, judged from bytecode: delegateBySig accepts only an ECDSA signature,
    no ERC-1271, no pause; a holder whose account takes real code loses it and keeps delegate. INFORMATIONAL PQ-19
    candidate; live. Refuter agreed; after verification a sentence on the owner''s functions with no check was dropped.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-ok passes at the block (path live), badsig/expired show ECDSA recovery and deadline, direct shows delegate by direct call, and both ERC-1271 selectors are absent"
  claims: "a282e3d884b09798a2e6d222e14d655369dfe5353213111a5dfaa3301792e6ca"
related: []
---

## What happens

The Hydrogens (H) token lets holders delegate votes by ECDSA signature (delegateBySig) or by calling delegate. The signed path is live: a fresh signature with the next nonce and an open deadline passes. A holder whose account takes real code loses it; an EIP-7702 delegation still works.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xf9026371e12f9ab81e8c7730d4abfeb234f95932#code) recovers the signer with ECDSA, checks its nonce and deadline, and asks no ERC-1271 wallet.
- [delegate](https://etherscan.io/address/0xf9026371e12f9ab81e8c7730d4abfeb234f95932#code) takes a direct call from the holder, with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode, read through a decompiler and confirmed by calls. delegateBySig(delegatee, nonce, expiry, v, r, s) builds the EIP-712 digest from DOMAIN_TYPEHASH (name, chainId, contract) and DELEGATION_TYPEHASH, recovers the signatory with the ecrecover precompile, reverts 'invalid signature' on a zero result, requires nonce == nonces[signatory]++ ('invalid nonce') and block.timestamp <= expiry ('signature expired'), then moves the signatory's votes to delegatee. delegate(delegatee) does the same for msg.sender with no signature. The code is not a proxy and cannot be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the only STATICCALL in the code forwards GAS (bytes 5afa), so the higher recovery price does not break it by itself.
- Ruled out: an ERC-1271 path: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector is in the code.
- Ruled out: a closed path: a delegateBySig call signed by a fresh key succeeds at the block; with expiry 0 it reverts 'signature expired'.
- Ruled out: a lost right: delegate accepts a direct call from any holder at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
