---
id: mintwrapperfactory-84b25f6d-rotate-signer-before-migrating
format: 2
title: Mint wrapper factory's attester must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the attester's account takes real code; the owner can replace the attester first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84b25f6d50000d5e64ef15a98bf0a9affa7b922c'
  name: MintWrapperFactory
  code: verified
  code_url: https://etherscan.io/address/0x84b25f6d50000d5e64ef15a98bf0a9affa7b922c#code
  copies: 2
  family: d5cb2dac7f1b71689101cd41430d7701
  upgradeable: 'no'
  admin: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the attester with setCreatorCoreAttester before moving the attester's account to real code.
evidence_level: source
checks:
- id: compare
  source: '0x84b25f6d50000d5e64ef15a98bf0a9affa7b922c'
  file: contracts/MintWrapperFactory.sol
  line: 436
  has: ) == creatorCoreAttester;
  says: the recovered address must equal the stored attester
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x84b25f6d50000d5e64ef15a98bf0a9affa7b922c'
  file: contracts/MintWrapperFactory.sol
  line: 477
  has: recovered = ecrecover(digest, v, r, s);
  says: the attestation is recovered with ecrecover
  for:
  - evidence-1
- id: entry
  source: '0x84b25f6d50000d5e64ef15a98bf0a9affa7b922c'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 202
  - 222
  has: proxy-based Creator Core
  says: the attested functions serve proxy-based creator contracts and require the attestation
  for:
  - what
- id: rotate
  source: '0x84b25f6d50000d5e64ef15a98bf0a9affa7b922c'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 253
  - 255
  has: creatorCoreAttester = attester_;
  says: the owner can replace the attester
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fees
  source: '0x84b25f6d50000d5e64ef15a98bf0a9affa7b922c'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 300
  - 305
  has: 'feeRecipient.call{value: amount}'
  says: ETH the factory holds is platform fees paid out to its fee recipient
  for:
  - whose
- id: attester
  call: '0x84b25f6d50000d5e64ef15a98bf0a9affa7b922c'
  fn: creatorCoreAttester()(address)
  is: '0xc8C0e35B7aecE482Fffc486FfD9A6067593c6D2E'
  says: the attester key at the block
  for:
  - what
- id: owner
  call: '0x84b25f6d50000d5e64ef15a98bf0a9affa7b922c'
  fn: owner()(address)
  is: '0x0f94325DCc0e118fb3454Bceff6bcd814aD2b58f'
  says: the owner that can call setCreatorCoreAttester
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  is: 7043
  says: the owner has sent 7,043 transactions
  for:
  - evidence-2
- id: count
  call: '0x84b25f6d50000d5e64ef15a98bf0a9affa7b922c'
  fn: allWrappersLength()(uint256)
  is: 0
  says: no wrapper has been created by this factory
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-84b25f6d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: the attested create functions recover with ecrecover (477) and require the stored creatorCoreAttester (436), setCreatorCoreAttester is owner-only (253-255) and the owner is an active account, fees go to the fee recipient (operator money), and allWrappersLength reads 0."
  claims: "b6e13fed5387f86e950174cdc4b029959aa5e4bee934522f726be11345491abb"
related: []
---

## What happens

The factory creates mint wrappers for proxy-based creator contracts only with an ECDSA attestation from one stored key. If that key's account takes real code, those attested creations fail until the owner sets a new attester; an EIP-7702 delegation keeps working. No wrapper has been created yet.

## Evidence

- The [verified source](https://etherscan.io/address/0x84b25f6d50000d5e64ef15a98bf0a9affa7b922c#code) accepts an attestation only when ecrecover returns the stored creatorCoreAttester.
- The [owner](https://etherscan.io/address/0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f), an active account, can replace the attester with setCreatorCoreAttester.

## Reviewer notes

### Mechanism

createWrapperWithCoreAttestation and createContinuationWrapperWithCoreAttestation call _requireCreatorCoreAttestation (lines 377-408), which reverts unless _isCreatorCoreAttestationValid (lines 410-437) returns true. That function requires approved implementation and proxy codehashes and an unexpired deadline, then recovers a 65-byte signature over an EIP-191 digest with ecrecover (_recover, line 477) and compares it with the stored creatorCoreAttester (line 436). setCreatorCoreAttester (lines 253-257, onlyOwner) replaces it. The unattested createWrapper path (lines 103-127, 310-340) needs no signature: it requires the creator's own codehash in approvedCreatorCodehashes, which the owner sets.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an attester with code: _isCreatorCoreAttestationValid has none (lines 410-437).
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover call (line 477), which forwards the gas it needs.
- Ruled out: an unset or migrated key: the attester at the block is 0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e, with no code and nonce 0, so it is presumed live.
- Ruled out: a lost owner: the owner holds an EIP-7702 delegation and has sent 7,043 transactions; its last call here, setCreatorLineageApproval at block 26,163,500, succeeded.
- Ruled out: the deployed MintWrapper contracts: none exist yet (allWrappersLength is 0), and their code is not this address's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
