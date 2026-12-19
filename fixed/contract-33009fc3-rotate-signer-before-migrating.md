---
id: contract-33009fc3-rotate-signer-before-migrating
format: 2
title: Linkdrop claim links stop working if their signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the master can add a new signer before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33009fc337c2d5c10c41b983e3965860fc8d1201'
  project: linkdrop
  code: bytecode
  code_url: https://etherscan.io/address/0x33009fc337c2d5c10c41b983e3965860fc8d1201#code
  proxy_of: '0xc737976bf98acedb0e4211813cf98cb6de85e304'
  copies: 103
  family: 1c4b1c3ac01778f1f8d68678aadd684f
  upgradeable: 'no'
  admin: '0xba051891b752ece3670671812486fe8dd34cc1c8'
value:
  usd: 596
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving a signer's account to real code, add a new signer with addSigner, reissue open links with
  it and remove the old key.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x33009fc337c2d5c10c41b983e3965860fc8d1201'
  has: 363d3d373d3d3d363d73c737976bf98acedb0e4211813cf98cb6de85e3045af4
  says: the address is a minimal clone that delegates to the code at 0xc737976bf98acedb0e4211813cf98cb6de85e304
  for:
  - what
- id: verify
  selector: '0xc737976bf98acedb0e4211813cf98cb6de85e304'
  fn: verifyLinkdropSignerSignature(uint256,address,uint256,uint256,address,bytes)
  says: the code has verifyLinkdropSignerSignature(uint256,address,uint256,uint256,address,bytes)
  for:
  - evidence-1
  - what
- id: sigerr
  bytecode: '0xc737976bf98acedb0e4211813cf98cb6de85e304'
  has: 494e56414c49445f4c494e4b44524f505f5349474e45525f5349474e4154555245
  says: the code holds the revert reason INVALID_LINKDROP_SIGNER_SIGNATURE
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x33009fc337c2d5c10c41b983e3965860fc8d1201'
  fn: isLinkdropSigner(address)(bool)
  args:
  - '0x865fa73770e2eaa7e109f605dd2af59ea34aa676'
  is: true
  says: the master's key is a linkdrop signer at the block
  for:
  - evidence-1
  - justification
  - what
- id: master
  call: '0x33009fc337c2d5c10c41b983e3965860fc8d1201'
  fn: linkdropMaster()(address)
  is: '0x865fa73770e2eaa7e109f605dd2af59ea34aa676'
  says: the campaign's master
  for:
  - action
  - evidence-2
  - what
- id: eoa
  code: '0x865fa73770e2eaa7e109f605dd2af59ea34aa676'
  is: empty
  says: the master is a plain key account with no code at the block
  for:
  - action
  - what
- id: masternonce
  nonce: '0x865fa73770e2eaa7e109f605dd2af59ea34aa676'
  is: 2447
  says: the master's key has sent 2,447 transactions, so it is live
  for:
  - notes
- id: paused
  call: '0x33009fc337c2d5c10c41b983e3965860fc8d1201'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: add
  call: '0x33009fc337c2d5c10c41b983e3965860fc8d1201'
  fn: addSigner(address)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x865fa73770e2eaa7e109f605dd2af59ea34aa676'
  is: true
  says: the master can add a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: addother
  call: '0x33009fc337c2d5c10c41b983e3965860fc8d1201'
  fn: addSigner(address)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: ONLY_LINKDROP_MASTER_OR_FACTORY
  says: anyone else but the master or the factory is refused
  for:
  - evidence-2
- id: remove
  call: '0x33009fc337c2d5c10c41b983e3965860fc8d1201'
  fn: removeSigner(address)(bool)
  args:
  - '0x865fa73770e2eaa7e109f605dd2af59ea34aa676'
  from: '0x865fa73770e2eaa7e109f605dd2af59ea34aa676'
  is: true
  says: the master can remove a signer, its own key included
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removeother
  call: '0x33009fc337c2d5c10c41b983e3965860fc8d1201'
  fn: removeSigner(address)(bool)
  args:
  - '0x865fa73770e2eaa7e109f605dd2af59ea34aa676'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: ONLY_LINKDROP_MASTER
  says: only the master can remove a signer
  for:
  - evidence-2
- id: withdraw
  call: '0x33009fc337c2d5c10c41b983e3965860fc8d1201'
  fn: withdraw()(bool)
  from: '0x865fa73770e2eaa7e109f605dd2af59ea34aa676'
  is: true
  says: the master can withdraw the ETH held
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x33009fc337c2d5c10c41b983e3965860fc8d1201'
  is: 330000000000000000
  says: the address holds 0.33 ETH
  for:
  - evidence-2
  - whose
- id: owner
  call: '0x33009fc337c2d5c10c41b983e3965860fc8d1201'
  fn: owner()(address)
  is: '0xba051891b752ece3670671812486fe8dd34cc1c8'
  says: the contract's owner is the factory at 0xba05…c1c8
  for:
  - project
- id: team
  ref: https://github.com/LinkdropHQ/generate-links/blob/a070c8cbcf7e0d43f1ce31cf70913898c8f341db/README.md#L23
  says: Linkdrop's own repository names 0xBa051891B752ecE3670671812486fe8dd34CC1c8 its Linkdrop factory address
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33009fc3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: links signed by a migrated signer never work again; it should say they stop working for
    good and the master must add a new signer and reissue them (the card was edited after this answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate on bytecode. A Linkdrop campaign clone
    pays claim links only when a stored signer approved them with ECDSA; the master''s key 0x865f...a676 is a signer
    and the master can addSigner and removeSigner. Correction by the reader, on the refuter''s objection: links
    a migrated signer already signed never verify again, so What happens now says they stop for good and the master
    must add a new signer and reissue them (the action already said so). Project linkdrop rests on owner() being
    the factory and a ref to LinkdropHQ''s README at a fixed commit.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyLinkdropSignerSignature returns false for a fresh key's signature and true once isLinkdropSigner[key] (slot 4) is set by state override, so the ECDSA signer list gates claims"
  claims: "3c689bd3e26eb4a32ead4146a04643ccc99b35b1e423cd8fc2bc2fe38ef6641f"
related: []
---

## What happens

This Linkdrop campaign pays claim links that a stored signer approved with an ECDSA signature. Its master's key is a signer; it is not paused. If a signer's account takes real code, links it signed stop working for good; the master must add a new signer and reissue them. A delegation still works.

## Evidence

- The [contract](https://etherscan.io/address/0x33009fc337c2d5c10c41b983e3965860fc8d1201#code) rejects a claim whose ECDSA signer is not in its signer list.
- Only the [master](https://etherscan.io/address/0x865fa73770e2eaa7e109f605dd2af59ea34aa676) or the factory can add a signer; only the master can remove one or withdraw the 0.33 ETH held.

## Reviewer notes

### Mechanism

The address is a minimal clone of unverified code at 0xc737…e304. Read from the bytecode and a decompilation: verifyLinkdropSignerSignature hashes the link parameters, recovers the signer with ecrecover and returns isLinkdropSigner[recovered]; claim and claimERC721 (callable only by the factory, owner() = 0xba05…c1c8) revert with INVALID_LINKDROP_SIGNER_SIGNATURE when it is false. A second recovery checks that the link key signed the receiver; link keys are fresh keys made for each link. initialize marks linkdropMaster as a signer. addSigner (master or factory) sets the flag, removeSigner (master) clears it. cancel and withdraw are master-only; withdraw sends the balance to the master with transfer.

### Checks

- Header facts: this address alone, at block 26,438,999; 103 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector and compares only the recovered address with the signer list (decompilation).
- Ruled out: a direct way to pay a link without a signature: claims are factory-only and need the signer's signature; the master can instead withdraw or cancel, which is its own exit, not a claim.
- Ruled out: a rated finding: the master can cancel any unclaimed link and withdraw the ETH without migrating, so a link holder's signature is taken back without it; no replay of this code is listed.
- Ruled out: funds-locked: withdraw pays the master with a 2,300-gas transfer, but destroy (master or factory) sends the balance to the master by selfdestruct, and a new signer can still sign payout links.
- Ruled out: an unused address: the clone is initialized with its own master and holds 0.33 ETH; 102 other clones run the same code and are not part of this card.
- Ruled out: activity: the dossier lists no call to this address in the 90 days to the block, and no recovery; the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
