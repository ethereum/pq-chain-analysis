---
id: mintwrapperfactory-f2582d75-rotate-signer-before-migrating
format: 2
title: Factory attester key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner can set a new attester, so the key can be rotated before the account moves to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2582d756ac3f70677142ed1b95bd790954f51bb'
  name: MintWrapperFactory
  code: verified
  code_url: https://etherscan.io/address/0xf2582d756ac3f70677142ed1b95bd790954f51bb#code
  copies: 1
  admin: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setCreatorCoreAttester with a new key before moving the owner's account to real code.
evidence_level: source
checks:
- id: compare
  source: '0xf2582d756ac3f70677142ed1b95bd790954f51bb'
  file: contracts/MintWrapperFactory.sol
  line: 313
  has: ) == creatorCoreAttester;
  says: the recovered address is compared with the stored attester
  for:
  - evidence-1
  - what
- id: recover
  source: '0xf2582d756ac3f70677142ed1b95bd790954f51bb'
  file: contracts/MintWrapperFactory.sol
  line: 354
  has: recovered = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover and no ERC-1271 call is made
  for:
  - what
- id: setter
  source: '0xf2582d756ac3f70677142ed1b95bd790954f51bb'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 160
  - 164
  has: function setCreatorCoreAttester(address attester_) external onlyOwner
  says: the owner can replace the attester
  for:
  - action
  - evidence-1
  - justification
- id: attester
  call: '0xf2582d756ac3f70677142ed1b95bd790954f51bb'
  fn: creatorCoreAttester()(address)
  is: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  says: the stored attester at the block
  for:
  - action
  - what
- id: owner
  call: '0xf2582d756ac3f70677142ed1b95bd790954f51bb'
  fn: owner()(address)
  is: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  says: the owner is the same address as the attester
  for:
  - action
  - justification
  - what
- id: delegation
  code: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the attester account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: wrappers
  call: '0xf2582d756ac3f70677142ed1b95bd790954f51bb'
  fn: allWrappersLength()(uint256)
  is: '0'
  says: the factory has created no wrappers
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
- who: r-f2582d75, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Factory attester key must be rotated before its account takes real code. The factory accepts a creator-contract
    attestation only if ECDSA recovers it to the stored attester address. That address, also the owner, holds an
    EIP-7702 delegation, which keeps working; real code there would stop it counting. The factory has created no
    wrappers. Call setCreatorCoreAttester with a new key before moving the owner''s account to real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
related: []
---

## What happens

The factory accepts a creator-contract attestation only if ECDSA recovers it to the stored attester address. That address, also the owner, holds an EIP-7702 delegation, which keeps working; real code there would stop it counting. The factory has created no wrappers.

## Evidence

- [MintWrapperFactory](https://etherscan.io/address/0xf2582d756ac3f70677142ed1b95bd790954f51bb#code) compares the recovered address with creatorCoreAttester, which the owner can replace.

## Reviewer notes

### Mechanism

createWrapperWithCoreAttestation (lines 115-152) calls _requireCreatorCoreAttestation, which calls _isCreatorCoreAttestationValid (lines 287-314). That recovers the digest signature with ecrecover (_recover, line 354) and compares it with creatorCoreAttester (line 313). setCreatorCoreAttester (lines 160-164) is onlyOwner. At the block the attester and the owner are the same address, 0x0f94...2b58f, whose code is an EIP-7702 delegation (0xef0100 + 63c0c19a...), which EIP-8151 still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the attestation check (lines 287-314) only calls ecrecover and has no code-size branch.
- Ruled out: a direct-call alternative: createWrapper (lines 92-113) skips the attestation, but needs creator code whose hash the owner approved, so unapproved creator code only enters through the attestation path.
- Ruled out: a fixed gas amount: the recovery is the ecrecover builtin, no gas amount in the source.
- Ruled out: an upgrade path: no proxy slots, owner is a plain Ownable account, the owner can only rotate the key by setCreatorCoreAttester.
- Ruled out: holdings: 0 ETH at the block; the one call in 90 days (block 25815472) was the owner's setCreatorCodehashApproval.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
