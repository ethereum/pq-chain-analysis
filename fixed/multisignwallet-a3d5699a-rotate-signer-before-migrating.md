---
id: multisignwallet-a3d5699a-rotate-signer-before-migrating
format: 2
title: Wallet owner must replace its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can replace its key first with a signed
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3d5699a389c1be44468add10134cb33f726d391'
  name: MultiSignWallet
  code: verified
  code_url: https://etherscan.io/address/0xa3d5699a389c1be44468add10134cb33f726d391#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Replace the owner key with replaceOwner before moving the owner's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa3d5699a389c1be44468add10134cb33f726d391'
  file: MultiSignWallet.sol
  line: 409
  has: signedAddresses[i] = ecrecover(recoverMsg, vs[i]+27, rs[i], ss[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xa3d5699a389c1be44468add10134cb33f726d391'
  file: MultiSignWallet.sol
  line: 457
  has: if(activeOwners[_owners[i]] == 0) {
  says: a recovered address that is not a stored owner is rejected
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xa3d5699a389c1be44468add10134cb33f726d391'
  file: MultiSignWallet.sol
  lines:
  - 145
  - 153
  has: _updateOwners(
  says: replaceOwner installs new owners after _validSignature accepts the current owners' signatures
  for:
  - action
  - evidence-2
  - justification
- id: owners
  call: '0xa3d5699a389c1be44468add10134cb33f726d391'
  fn: getOwners()(address[])
  is:
  - '0x277476621af600a7a26db21d5b75536ac1e50f2f'
  says: the wallet has one owner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: req
  call: '0xa3d5699a389c1be44468add10134cb33f726d391'
  fn: getOwnerRequiredParam()(uint256)
  is: '1'
  says: one signature is required
  for:
  - evidence-3
  - what
- id: ownercode
  code: '0x277476621af600a7a26db21d5b75536ac1e50f2f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner's account holds an EIP-7702 delegation, not real code
  for:
  - action
  - what
- id: init
  tx: '0xfb75fc0aaac3cc6ca8ea12760dbdadc5d7360bedd670528148b184a9b1432e74'
  to: '0xa3d5699a389c1be44468add10134cb33f726d391'
  ok: true
  says: the owner list was set by this transaction to the wallet
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a3d5699a, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wallet owner must replace its key before its account takes real code. This wallet moves funds and
    changes owners on ECDSA signatures from its owner list; the one owner is an account with an EIP-7702 delegation.
    If that account took real code, its signature would stop counting and the wallet would lock; a delegation keeps
    working. Replace the owner key with replaceOwner before moving the owner''s account to real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner loses and can send the transaction itself, since transfer and execute have no caller check (MultiSignWallet.sol:187, 194); its wallet vouches first for the signature _validSignature recovers with ecrecover (MultiSignWallet.sol:409) and checks against activeOwners (line 457). Native value leaves by call with all gas (line 480), so nothing else locks."
related: []
---

## What happens

This wallet moves funds and changes owners on ECDSA signatures from its owner list; the one owner is an account with an EIP-7702 delegation. If that account took real code, its signature would stop counting and the wallet would lock; a delegation keeps working.

## Evidence

- [_validSignature](https://etherscan.io/address/0xa3d5699a389c1be44468add10134cb33f726d391#code) recovers each signature with ecrecover and requires a stored owner.
- [replaceOwner](https://etherscan.io/address/0xa3d5699a389c1be44468add10134cb33f726d391#code) swaps owners when the current owners sign.
- [Initialization](https://etherscan.io/tx/0xfb75fc0aaac3cc6ca8ea12760dbdadc5d7360bedd670528148b184a9b1432e74) set one owner with one signature required.

## Reviewer notes

### Mechanism

_validSignature (MultiSignWallet.sol 401-420) requires at least getRequired() signatures, recovers each with ecrecover (line 409) and _distinctSignedOwners rejects any address with activeOwners == 0 (line 457). Transfer, execute, batchTransfer, owner changes and security changes all call it. replaceOwner (145-153) swaps owners once the required number of current owners sign. At the block the owner list is one EOA with an EIP-7702 delegation, required = 1. A delegation still recovers under EIP-8151; real code would not, and the wallet would have no owner that counts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: _validSignature only calls ecrecover (lines 401-420).
- Ruled out: a direct-call path: every function except initialize and receive needs _validSignature; initialize is closed (initialized flag set at the block).
- Ruled out: an unused template: the wallet was initialized and the owner list is set at the block.
- Ruled out: the two real replays in the dossier call other addresses, not this wallet, so none is cited.
- Ruled out: the security switch lowers the signature count but never below 1 (getRequired), so it does not help when the owner no longer counts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
