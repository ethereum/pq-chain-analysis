---
id: contract-1376addf-rotate-signer-before-migrating
format: 2
title: Launchpad rounds that set a signer stop if that key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a round sets a signer whose account takes real code; the two rounds found have
  none.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1376addfb28cf9505779c0104096c3a7075ad8c7'
  project: dagora
  code: bytecode
  code_url: https://etherscan.io/address/0x1376addfb28cf9505779c0104096c3a7075ad8c7#code
  proxy_of: '0x1a14a86f9596f17ea0e48f6e17eaaa6088ec8493'
  copies: 3
  family: 8ba11d9607ff839a791b97a06ba602a3
  upgradeable: 'no'
  admin: '0x1ed2e3c77f5a9cb202f16c7ea1e73153b649c71f'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If a future round sets a signer, pick a key whose account will not take real code, or change it before registration
  opens.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x1376addfb28cf9505779c0104096c3a7075ad8c7'
  has: 363d3d373d3d3d363d731a14a86f9596f17ea0e48f6e17eaaa6088ec84935af4
  says: the address is a minimal clone that delegates every call to the implementation 0x1a14…8493
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x1a14a86f9596f17ea0e48f6e17eaaa6088ec8493'
  has: 5b600084815261012f60205260409020600401546001600160a01b03161561181757600061179c853361353a565b90506117a8818561359e565b600086815261012f60205260409020600401546001600160a01b03908116911614611815
  says: registration skips the check if the round's signer is zero, else recovers a signature over round id and
    caller and requires that signer
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0x1a14a86f9596f17ea0e48f6e17eaaa6088ec8493'
  has: 5b604080517f6176f2ce93840bc6f6ca14ee2856ad015ced6e43ba1eb404491a99032be9ea8360208201529081018390526001600160a01b0382166060820152
  says: the signed message is a typed struct of the round id and the caller's address
  for:
  - what
- id: ecrec
  bytecode: '0x1a14a86f9596f17ea0e48f6e17eaaa6088ec8493'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a static call to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: redeemreg
  bytecode: '0x1a14a86f9596f17ea0e48f6e17eaaa6088ec8493'
  has: 60ff16610ba757610ba7858461166e56
  says: the buy function runs the signed registration for a caller not yet registered in the round
  for:
  - what
- id: no-1271
  bytecode: '0x1a14a86f9596f17ea0e48f6e17eaaa6088ec8493'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1a14a86f9596f17ea0e48f6e17eaaa6088ec8493'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: setter-sel
  bytecode: '0x1a14a86f9596f17ea0e48f6e17eaaa6088ec8493'
  has: 631498952b
  says: the code dispatches the round setter, selector 0x1498952b
  for:
  - evidence-2
- id: setter-auth
  bytecode: '0x1a14a86f9596f17ea0e48f6e17eaaa6088ec8493'
  has: 5b6033546001600160a01b03163314806113a757506113a7336107aa56
  says: the round setter is open to the owner in slot 0x33 or to an editor
  for:
  - action
  - evidence-2
  - justification
- id: setter-store
  bytecode: '0x1a14a86f9596f17ea0e48f6e17eaaa6088ec8493'
  has: 8401516004820180546001600160a01b03199081166001600160a01b03938416179091
  says: the round setter writes the new signer into field 4 of the round
  for:
  - action
  - evidence-2
  - justification
- id: setter-run
  bytecode: '0x1a14a86f9596f17ea0e48f6e17eaaa6088ec8493'
  has: 5b600082815261012f60205260409020600801541561316257600082815261012f60205260409020600801544210
  says: the round setter refuses a round whose registration start is set and already past
  for:
  - action
  - evidence-2
- id: setter-run-msg
  bytecode: '0x1a14a86f9596f17ea0e48f6e17eaaa6088ec8493'
  has: 4c61756e63687061643a204c61756e63687061642072756e
  says: 'that refusal reverts with ''Launchpad: Launchpad run'''
  for:
  - notes
- id: owner
  call: '0x1376addfb28cf9505779c0104096c3a7075ad8c7'
  fn: owner()(address)
  is: '0x1ed2e3c77f5a9cb202f16c7ea1e73153b649c71f'
  says: the owner that can set rounds
  for:
  - evidence-2
- id: owner-eoa
  code: '0x1ed2e3c77f5a9cb202f16c7ea1e73153b649c71f'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x1ed2e3c77f5a9cb202f16c7ea1e73153b649c71f'
  is: 0
  says: the owner has never sent a transaction, so its key is presumed live
  for:
  - notes
- id: team
  call: '0x1376addfb28cf9505779c0104096c3a7075ad8c7'
  data: '0x2a3bd17f'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000104461676f7261204c61756e636870616400000000000000000000000000000000'
  says: the contract names itself 'Dagora Launchpad' on chain
  for:
  - project
- id: r1-signer-zero
  storage: '0x1376addfb28cf9505779c0104096c3a7075ad8c7'
  slot: '0x307d6f7c8b377b8153e7ba34b68af7e5cb6f184d355c521ae25871a34f9073a2'
  is: 0
  says: round 0xc79c5fbd… (mapping slot 0x12f, field 4) has no signer
  for:
  - justification
  - what
- id: r2-signer-zero
  storage: '0x1376addfb28cf9505779c0104096c3a7075ad8c7'
  slot: '0x291b77dbb3ee4136c9b90a196a0fcebbd90ca5433ed017b59f7e0b1503c2b13e'
  is: 0
  says: round 0x395122f7… (field 4) has no signer
  for:
  - justification
  - what
- id: r1-end
  storage: '0x1376addfb28cf9505779c0104096c3a7075ad8c7'
  slot: '0x307d6f7c8b377b8153e7ba34b68af7e5cb6f184d355c521ae25871a34f9073a9'
  is: '0x65531e74'
  says: round 0xc79c5fbd… window ends at 1699946100 (14 Nov 2023)
  for:
  - what
- id: r2-end
  storage: '0x1376addfb28cf9505779c0104096c3a7075ad8c7'
  slot: '0x291b77dbb3ee4136c9b90a196a0fcebbd90ca5433ed017b59f7e0b1503c2b145'
  is: '0x655320cc'
  says: round 0x395122f7… window ends at 1699946700 (14 Nov 2023)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1376addf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: key-state: both rounds this clone ran store signer zero, so no signer key exists to migrate;
    title, what-2 and action presume one; path-closed: both rounds ended in Nov 2023 and nothing called it in 90
    days; the notice must state this dormancy and that only a new round with a signer reopens it; action: should
    read ''if a future round sets a signer, choose a key whose account will not take real code'', not rotate a current
    signer (the card was edited after this answer)'
- who: reader-51, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a PQ-17 migration notice, INFORMATIONAL, with the reader''s corrections. 0x1376addf is a
    clone of the unverified Dagora Launchpad code 0x1a14a86f: registering for a round, or buying in it unregistered,
    needs an ECDSA signature from the round''s stored signer when one is set, with no ERC-1271; the owner or an
    editor can set a round''s signer only before its registration opens. The refuter objected that the two rounds
    this clone is known to have run (0xc79c5fbd.., 0x395122f7..) have no signer stored and ended on 14 Nov 2023;
    the reader added the refuter''s storage checks and rewrote the title, justification, action and second sentence
    to say so. The card check then found ''both rounds it ran'' unproven, since other rounds cannot be listed without
    logs; the reader reworded it to ''the two rounds found''. Which other rounds exist stays the card''s open question,
    so it stays a candidate.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show registration and unregistered buys require ecrecover to equal round field 4, with no ERC-1271; the live owner or an editor sets it before a round opens; both known rounds store zero."
  claims: "c864e746aac532bf86a9b37fe8808522dbe909fc80a1dff8f1d507c353fe7942"
related: []
---

## What happens

Registering for a sale round, or buying in it unregistered, needs an ECDSA signature from the round's stored signer, when one is set. The two rounds found set no signer and ended in November 2023; a new round's signer would stop counting if its account took real code.

## Evidence

- The [code](https://etherscan.io/address/0x1a14a86f9596f17ea0e48f6e17eaaa6088ec8493#code) recovers a registration signature with ECDSA and compares it with the signer stored for the round.
- The [owner](https://etherscan.io/address/0x1ed2e3c77f5a9cb202f16c7ea1e73153b649c71f) or an editor can set a round's signer, but only before that round's registration opens.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0x1a14…8493 (unverified). Registration, selector 0x2a28e5a3 (round id, signature), enters the internal function at 0x166e: it requires the round's registration window (round struct fields 8 and 9 in mapping slot 0x12f), then, if field 4 (an address) is non-zero, builds an EIP-712 struct hash of a fixed type hash, the round id and the caller, recovers the 65-byte signature through the ecrecover precompile with all gas, and reverts 'Launchpad: Invalid Signature' unless the result equals field 4. The payable buy function, selector 0x01a1c9f8, calls the same registration for a caller not yet registered. The round setter, selector 0x1498952b, is open to the owner (slot 0x33) or an editor, and writes the whole round struct including field 4; it reverts 'Launchpad: Launchpad run' when the stored round's field 8 is set and already past, so a round whose registration has opened keeps its signer. A zero field 4 skips the signature. The owner 0x1ed2…c71f has no code and nonce 0 at the block: it has never sent a transaction and is presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards all gas (GAS before STATICCALL).
- Ruled out: a signature another party holds and acted on: the signature only admits the caller to a round; nothing already given is checked later.

### Questions

- Which round ids exist on this launchpad, and what signer (round field 4) and registration window (fields 8 and 9) does each have at block 26,438,999? Only the round-setting events show the ids; if no round sets a signer, registration needs no signature today.
- Who holds the round signer key, and which addresses are editors? Only logs or the team can tell.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
