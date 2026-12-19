---
id: contract-bb687032-signed-shortcut-lost
format: 2
title: BoredStrategy holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses gasless approval only; approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb68703200fd365ee8f8d12f3dce6cde8a89d983'
  code: bytecode
  code_url: https://etherscan.io/address/0xbb68703200fd365ee8f8d12f3dce6cde8a89d983#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve instead of permit; an EIP-7702 delegation keeps
  permit working.
evidence_level: bytecode
checks:
- id: name
  call: '0xbb68703200fd365ee8f8d12f3dce6cde8a89d983'
  fn: name()(string)
  is: BoredStrategy
  says: the token's name is BoredStrategy
  for:
  - what
- id: recover
  bytecode: '0xbb68703200fd365ee8f8d12f3dce6cde8a89d983'
  has: 5f60015afa8c3d511461340357
  says: permit calls the ecrecover precompile (address 1) with all remaining gas and compares the result with the
    owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0xbb68703200fd365ee8f8d12f3dce6cde8a89d983'
  has: 63ddafbaef5f526004601cfd
  says: when the recovered address differs, permit reverts InvalidPermit (0xddafbaef)
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  bytecode: '0xbb68703200fd365ee8f8d12f3dce6cde8a89d983'
  has: 4286101561331b57631a15a3cc
  says: permit reverts PermitExpired (0x1a15a3cc) once the deadline is before the block time
  for:
  - what
- id: live
  call: '0xbb68703200fd365ee8f8d12f3dce6cde8a89d983'
  data: '0xd505accf0000000000000000000000000376aac07ad725e01357b1725b5cec61ae10473c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b5fc0bcdde43c7cfabab70824d87dc6b1dbeafa81ccbe8cbbdd93df0ba50f9fa439781dc57cb73deff0a64a61e4cafe5fa03a6671d67972c1897019ea5581052e'
  is: 0x
  says: 'a permit signed by a fresh key (nonce 0, far deadline) succeeds at the block: the signed path is open'
  for:
  - evidence-2
  - what
- id: bad-sig
  call: '0xbb68703200fd365ee8f8d12f3dce6cde8a89d983'
  data: '0xd505accf0000000000000000000000000376aac07ad725e01357b1725b5cec61ae10473c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b5fc0bcdde43c7cfabab70824d87dc6b1dbeafa81ccbe8cbbdd93df0ba50f9fa439781dc57cb73deff0a64a61e4cafe5fa03a6671d67972c1897019ea5581052e'
  reverts_with: '0xddafbaef'
  says: the same signature over a different value recovers another address and reverts InvalidPermit
  for:
  - evidence-1
  - what
- id: approve
  call: '0xbb68703200fd365ee8f8d12f3dce6cde8a89d983'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x0376aac07ad725e01357b1725b5cec61ae10473c'
  is: true
  says: a holder's own direct approve call succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bb687032, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover-equals-owner check is in the bytecode (recover, invalid), a fresh-key permit passes at the block (live) and direct approve returns true (approve)"
  claims: "511ebb5ff2fee38f86a752d4e25ab08cab70beca08ac6c4aa345c0711e65f201"
related: []
---

## What happens

The BoredStrategy token's permit sets an allowance only when an ECDSA signature recovers to the holder; it asks the holder nothing else. Permit runs at the block, guarded by a deadline and a per-holder nonce. A holder whose account takes real code loses it and keeps approve.

## Evidence

- [permit](https://etherscan.io/address/0xbb68703200fd365ee8f8d12f3dce6cde8a89d983#code) recovers the signer with ecrecover and reverts unless it equals the holder.
- A fresh key's permit passes at the block, and [approve](https://etherscan.io/address/0xbb68703200fd365ee8f8d12f3dce6cde8a89d983#code) from the holder's own account succeeds.

## Reviewer notes

### Mechanism

The code is unverified; read from the bytecode. permit(owner,spender,value,deadline,v,r,s) reverts PermitExpired (0x1a15a3cc) when the deadline has passed, builds the EIP-712 digest with the holder's stored nonce, calls the ecrecover precompile with all remaining gas, and reverts InvalidPermit (0xddafbaef) unless the recovered address equals owner. It then increments the nonce, stores the allowance and emits Approval. A permit signed by a fresh key passes in a call at the block; the same signature with a changed value reverts InvalidPermit. approve(spender,value) called from the holder's own account returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit compares the recovered address with owner and reverts InvalidPermit otherwise, with no call to the holder in between.
- Ruled out: a closed path: a permit signed by a fresh key passes in a call at the block.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas, so the change breaks nothing here by itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
