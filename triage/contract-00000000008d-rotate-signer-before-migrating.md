---
id: contract-00000000008d-rotate-signer-before-migrating
format: 2
title: Quorum vault's signer keys must be replaced before they move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until two of its three signer keys move to real code; a quorum can replace a signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000008dc0dd5448646392332af924e2aa14'
  code: bytecode
  code_url: https://etherscan.io/address/0x00000000008dc0dd5448646392332af924e2aa14#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace each signer key with the quorum-signed authorization call before that key's account moves to real
  code.
evidence_level: bytecode
checks:
- id: quorum
  storage: '0x00000000008dc0dd5448646392332af924e2aa14'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the stored quorum of signatures is 2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth
  bytecode: '0x00000000008dc0dd5448646392332af924e2aa14'
  has: 61646472657373206973206e6f7420617574686f72697a656420746f20626520
  says: signatures are checked against a stored set of authorized addresses
  for:
  - what
- id: ecdsa
  bytecode: '0x00000000008dc0dd5448646392332af924e2aa14'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: signatures are recovered with ECDSA
  for:
  - what
- id: rotate
  says: a quorum-signed function sets an address's authorization
  bytecode: '0x00000000008dc0dd5448646392332af924e2aa14'
  has: 63ecb12e90
  for:
  - action
  - justification
  - what
- id: code
  code: '0x00000000008dc0dd5448646392332af924e2aa14'
  is: contract
  says: the address holds code
  for:
  - notes
- id: create
  tx: '0xb75a98ddd8840d9e17cd0d51f7252696fb2df82c78e657bcb08849fa1cc4fc52'
  ok: true
  says: the creation transaction, whose constructor input names three signers and a quorum of 2
  for:
  - evidence-1
- id: auth-s1
  storage: '0x00000000008dc0dd5448646392332af924e2aa14'
  slot: '0x8eb5ec27e028334dbe987686eb46d04031d07f028cb01145a68010b9b5ff2d02'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: signer 0x0000000000… is still authorized at the block
  for:
  - evidence-1
  - justification
  - what
- id: code-s1
  code: '0x0000000000d4075cbdbeed08a867ca1bc343c88c'
  is: empty
  says: signer 0x0000000000… has no code
  for:
  - what
- id: auth-s2
  storage: '0x00000000008dc0dd5448646392332af924e2aa14'
  slot: '0xc780a856026eb104399822bdab9bca31dbdf053b2910bb5394f6cf4994619fea'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: signer 0x0000000000… is still authorized at the block
  for:
  - evidence-1
  - justification
  - what
- id: code-s2
  code: '0x00000000008c7861c5e3735fc58993365f81cbcb'
  is: empty
  says: signer 0x0000000000… has no code
  for:
  - what
- id: auth-s3
  storage: '0x00000000008dc0dd5448646392332af924e2aa14'
  slot: '0x9bb984cc4dc4d52613ddc1e1d451f51349f12dbeea7c5ddcfab78ec48fd5a31b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: signer 0x0000000000… is still authorized at the block
  for:
  - evidence-1
  - justification
  - what
- id: code-s3
  code: '0x00000000000388c2b568972ac8aa9fea5430952e'
  is: empty
  says: signer 0x0000000000… has no code
  for:
  - what
- id: no1271
  bytecode: '0x00000000008dc0dd5448646392332af924e2aa14'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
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
- who: r-24e2aa14, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from bytecode and a decompile. Calls are accepted when ECDSA signatures
    from at least the stored quorum (slot 2, 2 at the block) of authorized addresses (an address-to-bool mapping
    in slot 1) sign them; a mismatch reverts with ''address is not authorized to be\u2026''. The constructor input
    of the creation transaction names three signers, all still authorized at the block and all without code. Function
    0xecb12e90, itself quorum-signed, sets an address''s authorization. No ERC-1271 path. INFORMATIONAL PQ-17 (was
    LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The creation input names three signers and a quorum of 2; each signer's mapping slot (keccak of the address and slot 1) holds 1 and none has code, and the ECDSA, authorization and rotation checks pass. A key holder's own migration is an INFORMATIONAL PQ-17 migration notice, and with an open question the card correctly stays a candidate."
  claims: "ab89edc0ee947b873118b5ddbd7ae769779f2cc1b4f8fb9ada26be6f910c7613"
related: []
---

## What happens

This unverified vault accepts a call only with ECDSA signatures from two of its three authorized signer keys. A signer whose account takes real code no longer counts; an EIP-7702 delegation keeps working. Signers are replaced by a quorum-signed call.

## Evidence

- The [creation transaction](https://etherscan.io/tx/0xb75a98ddd8840d9e17cd0d51f7252696fb2df82c78e657bcb08849fa1cc4fc52) names the three signers and a quorum of two.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompile. Calls are accepted when ECDSA signatures from at least the stored quorum (slot 2, 2 at the block) of authorized addresses (an address-to-bool mapping in slot 1) sign them; a mismatch reverts with 'address is not authorized to be…'. The constructor input of the creation transaction names three signers, all still authorized at the block and all without code. Function 0xecb12e90, itself quorum-signed, sets an address's authorization. No ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code has no isValidSignature selector.
- Ruled out: No key: all three constructor signers are still authorized at the block, so a key exists to rotate.
- Ruled out: Gas: the recovery is the ECDSA library's call with all gas, no fixed amount.

### Questions

- Who relies on this vault? It holds no ETH and no priced token at the block.
- Whose money is this vault for? Its signed payout takes a call from any sender, and only two of the three signers' signatures change the set. If it holds others' money, a signer who migrates can lock it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for #6132: only a call signed by two of the three signers changes the set; whose money the vault is for isn't established. Moved from `fixed/` to `triage/`.
