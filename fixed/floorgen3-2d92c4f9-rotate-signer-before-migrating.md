---
id: floorgen3-2d92c4f9-rotate-signer-before-migrating
format: 2
title: Floor Gen 3 claim signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop working if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d92c4f9f75308d0b9b098b142369032e4f901ff'
  name: FloorGen3
  code: verified
  code_url: https://etherscan.io/address/0x2d92c4f9f75308d0b9b098b142369032e4f901ff#code
  copies: 2
  family: d6c6577d5a71ff662a3e959c15dcf450
  upgradeable: 'no'
  admin: '0xd640c898b0902bd02f69de0fe8d0bd560956db76'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 39
impact: liveness
action: Call setClaimSigningAddress with a new key before the claim signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2d92c4f9f75308d0b9b098b142369032e4f901ff'
  file: FloorGen3.sol
  line: 1881
  has: address recoveredAddress = digest.recover(signature);
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2d92c4f9f75308d0b9b098b142369032e4f901ff'
  file: FloorGen3.sol
  line: 1882
  has: require(recoveredAddress == claimSigningKey
  says: the recovered address must equal the stored key
  for:
  - evidence-1
- id: setter
  source: '0x2d92c4f9f75308d0b9b098b142369032e4f901ff'
  file: FloorGen3.sol
  lines:
  - 1858
  - 1860
  has: function setClaimSigningAddress(address newSigningKey) public onlyOwner
  says: the owner can replace the key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2d92c4f9f75308d0b9b098b142369032e4f901ff'
  fn: owner()(address)
  is: '0xd640C898B0902bD02f69dE0FE8d0bd560956DB76'
  says: the owner is a live account
  for:
  - action
  - justification
  - what
- id: key-slot
  storage: '0x2d92c4f9f75308d0b9b098b142369032e4f901ff'
  slot: '0x8'
  is: '0x000000000000000000000000d05f9d82c76076d0af50d14ad7273984d25fa9e4'
  says: the stored claim key is set
  for:
  - what
- id: signer-eoa
  code: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  is: empty
  says: the claim key is an account with no code
  for:
  - justification
  - what
- id: active
  call: '0x2d92c4f9f75308d0b9b098b142369032e4f901ff'
  fn: claimingIsActive()(bool)
  is: true
  says: claiming is on
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2d92c4f9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: re-rated
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimTokens (FloorGen3.sol:2051) needs requiresClaim: ECDSA recover == claimSigningKey (1881-1882), no ERC-1271; setClaimSigningAddress (1858) lets owner rotate; claiming live."
  claims: "2213b38a19df72f34fbca7fc383e458faf16eccbfc479d09651eafb962bd10ec"
related: []
---

## What happens

Floor Gen 3 lets holders claim NFTs with a signature from one stored key. The signature is checked by ECDSA only; the key is a plain account today. If that account takes real code, claims fail until the owner sets a new key.

## Evidence

- [requiresClaim](https://etherscan.io/address/0x2d92c4f9f75308d0b9b098b142369032e4f901ff#code) recovers the signer with ECDSA and compares it to the stored key.
- [setClaimSigningAddress](https://etherscan.io/address/0x2d92c4f9f75308d0b9b098b142369032e4f901ff#code) lets the owner replace the key.

## Reviewer notes

### Mechanism

claimTokens uses the requiresClaim modifier (EIP712Claimable). It builds an EIP-712 digest and recovers the signer with OpenZeppelin 4.4.1 ECDSA.recover, then requires equality with claimSigningKey. There is no ERC-1271 path. The owner can call setClaimSigningAddress. Under EIP-8151 ecrecover returns nothing for an account with real code, so claims would fail until the key is replaced.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the modifier only calls ECDSA.recover (lines 1881-1882).
- Ruled out: a direct owner call doing the same as claimTokens: claimTokens is the only claim path; mint is a separate paid public sale.
- Ruled out: idle contract: 39 calls in the 90 days before the block, claiming is active.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
