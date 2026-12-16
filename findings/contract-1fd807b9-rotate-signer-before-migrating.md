---
id: contract-1fd807b9-rotate-signer-before-migrating
format: 2
title: A signed call trusts the owner key, which must be rotated first
status: candidate
severity: INFORMATIONAL
justification: The call needs the owner's signature; ownership can be moved first, so it is only a notice.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fd807b96fbf3347dc1ef933d1dccd21e9511dd7'
  code: bytecode
  code_url: https://etherscan.io/address/0x1fd807b96fbf3347dc1ef933d1dccd21e9511dd7#code
  proxy_of: '0x11fb611d046f503c17b58169699c58696d7b8e37'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf092656211992064dd7d661a431cc8a21db2087c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to another account before the owner's account moves to real code.
evidence_level: bytecode
checks:
- id: own
  call: '0x1fd807b96fbf3347dc1ef933d1dccd21e9511dd7'
  data: '0x459e03c700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000003616263000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419af557a6d69ec636e78df1cabeac5820cfeb901072f532c62f2286c3b1c70d5b3d2a0c0fe29ede5e6c0bcd56df9c7d58b9d64d37bc197e6be3047af19dae77101b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x1fd807b96fbf3347dc1ef933d1dccd21e9511dd7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000033': '0x000000000000000000000000c70fd2d87134e530eeae9430f8f4530398cac6fc'
  reverts_with: Ether value is insufficient
  says: with the owner slot set to the signing key, a signature by that key passes the signature check and stops
    at the Ether check
  for:
  - evidence-1
  - justification
  - what
- id: wrong
  call: '0x1fd807b96fbf3347dc1ef933d1dccd21e9511dd7'
  data: '0x459e03c700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000003616263000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419af557a6d69ec636e78df1cabeac5820cfeb901072f532c62f2286c3b1c70d5b3d2a0c0fe29ede5e6c0bcd56df9c7d58b9d64d37bc197e6be3047af19dae77101b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Signature is invalid
  says: 'the same call with the real owner in place reverts with Signature is invalid: the signature is by another
    key'
  for:
  - evidence-1
  - justification
  - what
- id: pausedrun
  call: '0x1fd807b96fbf3347dc1ef933d1dccd21e9511dd7'
  data: '0x459e03c700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000003616263000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419af557a6d69ec636e78df1cabeac5820cfeb901072f532c62f2286c3b1c70d5b3d2a0c0fe29ede5e6c0bcd56df9c7d58b9d64d37bc197e6be3047af19dae77101b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x1fd807b96fbf3347dc1ef933d1dccd21e9511dd7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000033': '0x000000000000000000000000c70fd2d87134e530eeae9430f8f4530398cac6fc'
        '0x0000000000000000000000000000000000000000000000000000000000000065': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'Pausable: paused'
  says: 'the same call with the pause slot set reverts with Pausable: paused'
  for:
  - what
- id: paused
  call: '0x1fd807b96fbf3347dc1ef933d1dccd21e9511dd7'
  fn: paused()(bool)
  is: false
  says: paused() returns false at the block
  for:
  - what
- id: owner
  call: '0x1fd807b96fbf3347dc1ef933d1dccd21e9511dd7'
  fn: owner()(address)
  is: '0x997d256d684e423BbE08054CE7780Faf8680BAd2'
  says: owner() returns the account whose signature the call needs
  for:
  - what
- id: ownercode
  code: '0x997d256d684e423bbe08054ce7780faf8680bad2'
  is: empty
  says: the owner account holds no code at the block
  for:
  - what
- id: ownernonce
  nonce: '0x997d256d684e423bbe08054ce7780faf8680bad2'
  min: 1175
  says: the owner account has sent at least 1175 transactions
  for:
  - what
- id: xferno
  call: '0x1fd807b96fbf3347dc1ef933d1dccd21e9511dd7'
  fn: transferOwnership(address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: transferOwnership reverts for a caller that is not the owner
  for:
  - action
- id: xferyes
  call: '0x1fd807b96fbf3347dc1ef933d1dccd21e9511dd7'
  fn: transferOwnership(address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0x997d256d684e423bbe08054ce7780faf8680bad2'
  is: null
  says: transferOwnership succeeds when called by the owner
  for:
  - action
  - justification
- id: no1271
  selector: '0x11fb611d046f503c17b58169699c58696d7b8e37'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's code has no isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The call needs the owner''s signature; ownership can be moved first, so
    it is only a notice. (candidate); the refuter was unsure, with these remarks the reader accepted as wording
    or stated limits: what-1/title: the card never says what the signed call (0x459e03c7) does, so a reader cannot
    tell what stops working; state: guards ''Time is expired'' and ''Already confirmed'' exist in the bytecode and
    were not read; live/closed not established, keep a candidate.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner-slot differential (own passes to the Ether check, wrong reverts Signature is invalid), owner() EOA with nonce, paused() false and transferOwnership by owner are all read."
  claims: "682ac8b0e83b739daea00d20675c08148476dc154238fc44b135b71d5f7554cd"
related: []
---

## What happens

The signed call passes only when the signature is by the owner. The owner is an account with no code that has sent transactions. paused() returns false; a paused state makes the call revert.

## Evidence

- [The proxy](https://etherscan.io/address/0x1fd807b96fbf3347dc1ef933d1dccd21e9511dd7) reverts a signature by another key with Signature is invalid.

## Reviewer notes

### Mechanism

own and wrong: one call, one variable, the owner slot; the signature check compares against the owner. pausedrun and paused: the pause state. xferno and xferyes: who may move ownership. no1271: selector absent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271 shows the implementation code has no 0x1626ba7e selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
