---
id: wnftv2envelop721-7f28e28f-signed-shortcut-lost
format: 2
title: Signed calls stop for a wallet owner whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner loses only the signed route; the direct call stays open, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f28e28f2c2b0e75fefc8a86e5bbe0325264a46d'
  name: WNFTV2Envelop721
  code: verified
  code_url: https://etherscan.io/address/0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab#code
  proxy_of: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use the direct call, or sign with another trusted signer, before moving the owner's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  file: src/impl/WNFTV2Envelop721.sol
  line: 16
  has: contract WNFTV2Envelop721 is
  says: the implementation's contract name
  for:
  - name
- id: clone
  bytecode: '0x7f28e28f2c2b0e75fefc8a86e5bbe0325264a46d'
  has: 04c65a388a50f3cdeea00bcb79b42e173b93a8ab
  says: the clone's code embeds the implementation address
  for:
  - notes
- id: recover
  source: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  file: src/impl/WNFTV2Envelop721.sol
  lines:
  - 403
  - 413
  has: ECDSA.tryRecover(
  says: the signed check recovers with ECDSA and reverts unless the recovered address has signer status
  for:
  - evidence-1
  - justification
  - what
- id: signed
  source: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  file: src/impl/WNFTV2Envelop721.sol
  lines:
  - 252
  - 260
  has: _isValidSigner(_target, _value, _data, _signature);
  says: executeEncodedTxBySignature runs the signed check before the internal call
  for:
  - notes
- id: direct
  source: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  file: src/impl/WNFTV2Envelop721.sol
  lines:
  - 222
  - 229
  has: onlyWnftOwner
  says: executeEncodedTx is guarded by the owner check and runs the same internal call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7f28e28f2c2b0e75fefc8a86e5bbe0325264a46d'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xf315B9006C20913D6D8498BDf657E778d4Ddf2c4'
  says: the owner of token 1
  for:
  - notes
- id: status
  call: '0x7f28e28f2c2b0e75fefc8a86e5bbe0325264a46d'
  fn: getSignerStatus(address)(bool)
  args:
  - '0xf315B9006C20913D6D8498BDf657E778d4Ddf2c4'
  is: true
  says: the owner has signer status
  for:
  - what
- id: owner-code
  code: '0xf315b9006c20913d6d8498bdf657e778d4ddf2c4'
  is: empty
  says: the owner's account holds no code
  for:
  - what
- id: direct-ok
  call: '0x7f28e28f2c2b0e75fefc8a86e5bbe0325264a46d'
  fn: executeEncodedTx(address,uint256,bytes)(bytes)
  args:
  - '0xf315B9006C20913D6D8498BDf657E778d4Ddf2c4'
  - 0
  - 0x
  from: '0xf315B9006C20913D6D8498BDf657E778d4Ddf2c4'
  is: 0x
  says: the owner's direct call runs at the block
  for:
  - action
  - justification
  - what
- id: guard
  source: '0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab'
  file: src/impl/Singleton721.sol
  lines:
  - 102
  - 108
  has: currOwner == _sender || isApprovedForAll(currOwner, _sender) || getApproved(TOKEN_ID) == _sender
  says: the owner check admits the owner, an operator approved for all, or the approved address
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x7f28e28f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the direct call is open to the owner, approved-for-all operators and the token''s
    approved address, not the owner alone (the card was edited after this answer)'
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-19 INFORMATIONAL, moved to signed-shortcut-lost: the clone''s signed call recovers with ECDSA
    and the token''s owner, an approved operator or the approved address can make the same call directly; the refuter''s
    one objection (the direct call is open to the owner alone) was fixed by the author after that answer, so no
    new refuter was run.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeEncodedTxBySignature (WNFTV2Envelop721.sol:252) recovers via ECDSA and accepts ownerOf; executeEncodedTx (222) has onlyWnftOwner, same ifUnlocked, runs from owner at block; owner has no code"
  claims: "9f34e2e5fd2ca4609c517cb996cd2962e0149ee8dd2a5f970c43ac880a837646"
related: []
---

## What happens

The signed call recovers its signer with ECDSA and accepts the token's owner. The owner can make the same call directly, and the owner's account holds no code. An owner whose account takes real code loses the signed route only.

## Evidence

- [The signed check](https://etherscan.io/address/0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab#code) recovers with ECDSA and compares the result with the signer status.
- [The direct call](https://etherscan.io/address/0x04c65a388a50f3cdeea00bcb79b42e173b93a8ab#code) is open to the token's owner, an operator approved for all, or the approved address.

## Reviewer notes

### Mechanism

recover: the signed function checks the signature with ECDSA tryRecover and requires the recovered address to have signer status; status: the owner has it. direct: the function guarded by the owner check (owner, operator approved for all, or approved address) reaches the same internal call. direct-ok: it runs from the owner at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: name: the implementation's contract name; owner-code: the owner's account holds no code at the block; clone: the address's code embeds the implementation address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
