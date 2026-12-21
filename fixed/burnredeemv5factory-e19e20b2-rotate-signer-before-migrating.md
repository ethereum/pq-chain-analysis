---
id: burnredeemv5factory-e19e20b2-rotate-signer-before-migrating
format: 2
title: BurnRedeemV5Factory attester must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed creation works until the attester account takes real code; the owner can then replace that
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe19e20b2652c6c14c758a1ba5b7868142ad4fea3'
  name: BurnRedeemV5Factory
  code: verified
  code_url: https://etherscan.io/address/0xe19e20b2652c6c14c758a1ba5b7868142ad4fea3#code
  copies: 2
  family: 65c8ea8577cff12016718af3b8a331f0
  admin: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the attester with setCreatorCoreAttester before moving the attester's account to real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xe19e20b2652c6c14c758a1ba5b7868142ad4fea3'
  file: contracts/CreatorCoreFactoryBase.sol
  line: 289
  has: recovered = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe19e20b2652c6c14c758a1ba5b7868142ad4fea3'
  file: contracts/CreatorCoreFactoryBase.sol
  line: 194
  has: ) == creatorCoreAttester;
  says: the recovered address is compared with the stored attester
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe19e20b2652c6c14c758a1ba5b7868142ad4fea3'
  file: contracts/CreatorCoreFactoryBase.sol
  line: 67
  has: function setCreatorCoreAttester(address attester_) external onlyOwner {
  says: only the owner can replace the attester
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe19e20b2652c6c14c758a1ba5b7868142ad4fea3'
  fn: owner()(address)
  is: '0x0f94325DCc0e118fb3454bceff6bcd814aD2b58f'
  says: the owner at the block
  for:
  - action
  - justification
- id: attester
  call: '0xe19e20b2652c6c14c758a1ba5b7868142ad4fea3'
  fn: creatorCoreAttester()(address)
  is: '0xc8C0e35B7aecE482Fffc486FfD9A6067593c6D2E'
  says: the stored attester
  for:
  - justification
  - what
- id: attester-code
  code: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  is: empty
  says: the attester account has no code
  for:
  - what
- id: attester-nonce
  nonce: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  is: 0
  says: the attester has sent no transaction
  for:
  - notes
- id: gate
  source: '0xe19e20b2652c6c14c758a1ba5b7868142ad4fea3'
  file: contracts/BurnRedeemV5Factory.sol
  line: 27
  has: if (!publicCreationEnabled && msg.sender != owner()) revert CreationRestrictedToOwner();
  says: while public creation is off only the owner can create
  for:
  - what
- id: public
  call: '0xe19e20b2652c6c14c758a1ba5b7868142ad4fea3'
  fn: publicCreationEnabled()(bool)
  is: false
  says: public creation is off
  for:
  - what
- id: drops
  call: '0xe19e20b2652c6c14c758a1ba5b7868142ad4fea3'
  fn: allDropsLength()(uint256)
  is: 0
  says: no drop has been created
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xe19e20b2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: stored signer checked with ECDSA only; refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checked source: ecrecover (Base:289) result compared to creatorCoreAttester (Base:194) in createBurnRedeemWithCoreAttestation; onlyOwner setter at line 67; no ERC-1271; reads match."
  claims: "e94538aa06e05d80c3b2acdbb2e3407eb56b1317039dae2be4305f1a9ae14b08"
related: []
---

## What happens

BurnRedeemV5Factory accepts a drop-creation attestation only if ecrecover returns the stored attester. If the attester's account takes real code, its signatures stop recovering to it. Today public creation is off, so only the owner can call it, and no drop has been created.

## Evidence

- [The attestation check](https://etherscan.io/address/0xe19e20b2652c6c14c758a1ba5b7868142ad4fea3#code) compares the ecrecover result with the stored attester.
- [setCreatorCoreAttester](https://etherscan.io/address/0xe19e20b2652c6c14c758a1ba5b7868142ad4fea3#code) lets the owner replace the attester.

## Reviewer notes

### Mechanism

ecrecover and match show the attestation is recovered and compared with the stored attester. setter and owner show the owner replaces it. attester-code and attester-nonce show the attester has no code and has sent nothing. gate, public and drops show the state at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no ERC-1271 branch: ecrecover and match show the only signature test is the recovery compared with the stored address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
