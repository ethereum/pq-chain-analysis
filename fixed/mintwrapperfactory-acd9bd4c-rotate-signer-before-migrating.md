---
id: mintwrapperfactory-acd9bd4c-rotate-signer-before-migrating
format: 2
title: Mint wrapper factory attestations stop if the attester moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The signed path stops if the attester's account takes real code; the live owner can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacd9bd4c0e80f3169c30723ec21f6026fd7ec165'
  name: MintWrapperFactory
  code: verified
  code_url: https://etherscan.io/address/0xacd9bd4c0e80f3169c30723ec21f6026fd7ec165#code
  copies: 2
  family: 1729d266791eb0553928bb0b0dc6bd64
  upgradeable: 'no'
  admin: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the attester with setCreatorCoreAttester before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xacd9bd4c0e80f3169c30723ec21f6026fd7ec165'
  file: contracts/MintWrapperFactory.sol
  line: 387
  has: recovered = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xacd9bd4c0e80f3169c30723ec21f6026fd7ec165'
  file: contracts/MintWrapperFactory.sol
  line: 346
  has: ) == creatorCoreAttester;
  says: the recovered address must equal the stored attester
  for:
  - evidence-1
  - what
- id: setter
  source: '0xacd9bd4c0e80f3169c30723ec21f6026fd7ec165'
  file: contracts/MintWrapperFactory.sol
  line: 170
  has: function setCreatorCoreAttester(address attester_) external onlyOwner {
  says: the owner replaces the attester
  for:
  - action
  - justification
- id: attester
  call: '0xacd9bd4c0e80f3169c30723ec21f6026fd7ec165'
  fn: creatorCoreAttester()(address)
  is: '0xc8C0e35B7aecE482Fffc486FfD9A6067593c6D2E'
  says: one stored attester key
  for:
  - what
- id: owner
  call: '0xacd9bd4c0e80f3169c30723ec21f6026fd7ec165'
  fn: owner()(address)
  is: '0x0f94325DCc0e118fb3454Bceff6bcd814aD2b58f'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  min: 7043
  says: the owner account has sent transactions
  for:
  - action
  - justification
- id: wrappers
  call: '0xacd9bd4c0e80f3169c30723ec21f6026fd7ec165'
  fn: allWrappersLength()(uint256)
  is: '0'
  says: no wrapper has been created
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-acd9bd4c, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mint wrapper factory attestations stop if the attester moves to real code. The factory deploys a
    mint wrapper on a signed attestation from one stored attester key. If the attester''s account takes real code,
    its signatures stop counting; an EIP-7702 delegation keeps working. No wrapper exists yet. Replace the attester
    with setCreatorCoreAttester before its account moves to real code. INFORMATIONAL PQ-17 (confirmed), kept from
    the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

The factory deploys a mint wrapper on a signed attestation from one stored attester key. If the attester's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. No wrapper exists yet.

## Evidence

- [The attestation check](https://etherscan.io/address/0xacd9bd4c0e80f3169c30723ec21f6026fd7ec165#code) recovers the signer with ecrecover and compares it with the stored attester.

## Reviewer notes

### Mechanism

createWrapperWithCoreAttestation calls _requireCreatorCoreAttestation, which calls _isCreatorCoreAttestationValid (lines 320-347). That recovers the signature with ecrecover (_recover, line 387) and requires the result to equal creatorCoreAttester. setCreatorCoreAttester (lines 170-174) is onlyOwner and replaces it. The owner is a live account.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: direct path: createWrapper (lines 98-121) needs no signature, only an approved creator codehash and that the caller owns the creator contract, so wrapper creation stays open if the attester stops counting.
- Ruled out: key state: the attester has no code and has never sent a transaction at the block, so it is presumed live; its holder is not shown by the chain or source.
- Ruled out: no ERC-1271 path: _recover (lines 375-388) only calls ecrecover.
- Ruled out: other copy: one more address runs the same code; not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
