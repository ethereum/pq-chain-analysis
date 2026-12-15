---
id: mintwrapperfactory-4aad4a61-rotate-signer-before-migrating
format: 2
title: Attested wrapper creation stops if the attester's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the attester's account takes real code; the factory's owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4aad4a6169f6431e5d207d90363c49bdf40f399e'
  name: MintWrapperFactory
  code: verified
  code_url: https://etherscan.io/address/0x4aad4a6169f6431e5d207d90363c49bdf40f399e#code
  copies: 3
  family: bdf25740c660320bc69cecdacb6f5de6
  upgradeable: 'no'
  admin: '0x88121c4001ff55aa3e90270c50c390195c723bb8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Set a new attester with setCreatorCoreAttester before the attester's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x4aad4a6169f6431e5d207d90363c49bdf40f399e'
  file: contracts/MintWrapperFactory.sol
  line: 377
  has: recovered = ecrecover(digest, v, r, s);
  says: the attestation signature is recovered with ecrecover, with no gas limit fixed at the call
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x4aad4a6169f6431e5d207d90363c49bdf40f399e'
  file: contracts/MintWrapperFactory.sol
  line: 336
  has: ) == creatorCoreAttester;
  says: the recovered address must equal the stored creatorCoreAttester
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4aad4a6169f6431e5d207d90363c49bdf40f399e'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 162
  - 165
  has: creatorCoreAttester = attester_;
  says: setCreatorCoreAttester, callable only by the owner, writes the attester slot
  for:
  - action
  - evidence-2
  - justification
  - what
- id: plain
  source: '0x4aad4a6169f6431e5d207d90363c49bdf40f399e'
  file: contracts/MintWrapperFactory.sol
  line: 94
  has: function createWrapper(
  says: the plain creation path exists beside the attested one
  for:
  - notes
- id: attester
  call: '0x4aad4a6169f6431e5d207d90363c49bdf40f399e'
  fn: creatorCoreAttester()(address)
  is: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  says: the attester key stored at the pinned block
  for:
  - what
- id: attester-code
  code: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  is: empty
  says: the attester account has no code today, so the recovery still works
  for:
  - what
- id: attester-nonce
  nonce: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  is: 0
  says: the attester account has not sent a transaction up to the pinned block
  for:
  - notes
- id: owner
  call: '0x4aad4a6169f6431e5d207d90363c49bdf40f399e'
  fn: owner()(address)
  is: '0x88121c4001ff55aa3e90270c50c390195c723bb8'
  says: the owner that can set a new attester
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x88121c4001ff55aa3e90270c50c390195c723bb8'
  is: empty
  says: the owner is an account without code, so it can send the rotation transaction
  for:
  - what
- id: owner-nonce
  nonce: '0x88121c4001ff55aa3e90270c50c390195c723bb8'
  is: 5
  says: the owner has sent five transactions and is live
  for:
  - evidence-2
- id: wrappers
  call: '0x4aad4a6169f6431e5d207d90363c49bdf40f399e'
  fn: allWrappersLength()(uint256)
  is: 2
  says: two wrappers have been created through this factory
  for:
  - evidence-3
  - what
- id: used
  tx: '0xc1f22048f7d18fb74c314714e397985f3fb75228dc7d7adc9629bc0d3fa0d4e0'
  to: '0x4aad4a6169f6431e5d207d90363c49bdf40f399e'
  ok: true
  says: a wrapper creation called this factory and succeeded
  for:
  - evidence-3
  - what
- id: nobalance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4aad4a6169f6431e5d207d90363c49bdf40f399e'
  is: 0
  says: the factory held no ETH at the pinned block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4aad4a61, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MintWrapperFactory (verified source, 402 lines): the attested creation path recovers an EIP-712
    attestation with raw ecrecover (line 377) and requires it to equal the single stored creatorCoreAttester (line
    336); the attester is replaceable only by the owner-only setCreatorCoreAttester (162-166), and the owner at
    the block is a live EOA (nonce 5) — correcting the old row''s framing: the action is the factory owner''s, not
    the key holder''s. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — attested creation stops counting
    once the attester''s account takes real code, until the owner installs another attester; an EIP-7702 delegation
    keeps working, the plain createWrapper path never reads the attester, and nothing is locked. State at the block:
    attester codeless and never-transacting (presumed live), two wrappers already created, 0 ETH held, the traced
    creation used the plain path, and the latest 90-day transaction is an EIP-7702 router call embedding a plain
    createWrapper. The study''s tables list two more addresses running this code (listed on the lane task for the
    copies wave); this card covers this address alone. Author and refuter agree (15 re-run checks); no correction
    to the draft.'
- who: "reader-88"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches verified source and node: ecrecover (line 377) compared to stored attester (line 336), onlyOwner setter, codeless attester (nonce 0), live owner, 2 wrappers, tx ok, no ETH; no duplicate."
  claims: "17ee00d61a4b9529356b908b036b8ef8f427ec86b2a42134e8971b480240bd06"
related: []
---

## What happens

Creators use this factory to deploy mint wrappers; two exist. One creation path accepts an attestation signature, recovered with ECDSA and compared with one stored attester address. If the attester's account takes real code, that path stops until the factory's owner sets a new attester.

## Evidence

- The [verified source](https://etherscan.io/address/0x4aad4a6169f6431e5d207d90363c49bdf40f399e#code) recovers each attestation with ECDSA and compares it with the stored attester.
- `setCreatorCoreAttester` replaces the attester; the [owner](https://etherscan.io/address/0x88121c4001ff55aa3e90270c50c390195c723bb8) can set a new one.
- A [wrapper creation](https://etherscan.io/tx/0xc1f22048f7d18fb74c314714e397985f3fb75228dc7d7adc9629bc0d3fa0d4e0) at block 25,876,427 called this factory and succeeded.

## Reviewer notes

### Mechanism

createWrapperWithCoreAttestation (line 117) calls _requireCreatorCoreAttestation, whose last step is _isCreatorCoreAttestationValid: after the deadline and signature-length checks it recovers the attestation signature with ecrecover in _recover (line 377) and requires the recovered address to equal the stored creatorCoreAttester (lines 325-336). That slot is written only by the constructor (line 68) and by setCreatorCoreAttester (lines 162-165), which is onlyOwner; the owner at block 26,438,999 is 0x8812…3bb8, an account with no code that has sent five transactions. The stored attester is 0xc8C0…6D2E, an account with no code whose transaction count is 0 at the block, so the path works today and the key is presumed live. Under EIP-8151, once that account takes real code, ecrecover returns nothing for it, the comparison fails, and every attested creation reverts with CreatorAttestationInvalid until the owner installs a new attester; an EIP-7702 delegation on that account would still recover. createWrapper (line 94) takes no signature and never reads creatorCoreAttester, so the plain path and the wrappers already created keep working, and nothing is locked; the factory held no ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path for an attester with code: the verified source has none; the only recovery is the ecrecover in _recover.
- Ruled out: A fixed gas below 6,100 on the recovery: the code calls ecrecover with no gas limit (line 377), so under the change the recovery still runs; only its answer changes for a signer with real code.
- Ruled out: A transaction that fails only on its sender's gas limit: the study's tables record no traced recovery by this address and no replay of its code family.
- Ruled out: A closed path: createWrapperWithCoreAttestation is open today, the attester account has no code, and the owner can set a new attester at any time.
- Ruled out: An unused implementation: this address is the factory itself; two wrappers were created through it, one of them at block 25,876,427.
- Ruled out: The plain creation path (createWrapper, line 94) needs no attestation and is unaffected; it requires the owner to approve the creator's own codehash instead.
- Ruled out: Other copies: the study's tables list two more addresses running this code; their state is their own, and this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
