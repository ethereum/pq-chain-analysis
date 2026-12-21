---
id: plantoid-ffe18b42-signed-shortcut-lost
format: 2
title: Plantoid 14 holders lose vote delegation by signature on real code
status: confirmed
severity: INFORMATIONAL
justification: Only holders whose accounts take real code lose signed delegation; they can still delegate directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffe18b42de363a9b06b6a6a91733f50f998c3f13'
  name: Plantoid
  code: verified
  code_url: https://etherscan.io/address/0x580fdc17a820e3c0d17fbcd1137483c5332fceb6#code
  proxy_of: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  copies: 11
  family: dbba744d99bed4b919181455322aa34d
  upgradeable: 'no'
  admin: '0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98'
value:
  usd: 2776
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate votes with a direct delegate call from the holder's own account instead of signing, once it takes
  real code.
evidence_level: source
checks:
- id: inherit
  source: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  file: contracts/Plantoid.sol
  line: 17
  has: contract Plantoid is IPlantoid, ERC721Checkpointable, OwnableUpgradeable {
  says: Plantoid inherits the checkpointed voting NFT
  for:
  - what
- id: sig
  source: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  file: contracts/base/ERC721Checkpointable.sol
  lines:
  - 140
  - 144
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signatory and delegates its votes
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  file: contracts/base/ERC721Checkpointable.sol
  lines:
  - 113
  - 116
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the holder delegate by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xffe18b42de363a9b06b6a6a91733f50f998c3f13'
  fn: totalSupply()(uint256)
  is: '73'
  says: 73 tokens exist at this address at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ffe18b42, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Plantoid 14 (clone of 0x580fdc17, verified): delegateBySig accepts only the holder''s ECDSA signature
    (no ERC-1271, all gas) beside a direct delegate: Re-rated from LOW to INFORMATIONAL PQ-19 (no permit, contrary
    to the old note). The address''s fixed-signer path (revealContent, plantoidAddress set once by init) is added
    as its own row. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All four checks pass at the block and support the card: delegateBySig uses ecrecover, and delegate gives the same act by a direct call. PQ-19, migration-notice, INFORMATIONAL and impact liveness follow the rules."
  claims: "50c78c5c632678c2d5f86a1536c0b1ba45e1e478e42c0f443eddf6bb4cc6b5cc"
related: []
---

## What happens

This Plantoid NFT lets a holder delegate its voting power by an ECDSA signature that anyone can submit. A holder whose account takes real code can no longer sign it; an EIP-7702 delegation keeps working, and the holder can still delegate by a direct call.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x580fdc17a820e3c0d17fbcd1137483c5332fceb6#code) recovers the signer with ecrecover; delegate does the same for the caller.

## Reviewer notes

### Mechanism

The clone runs Plantoid (0x580f...), which inherits ERC721Checkpointable. delegateBySig (lines 127-145) builds an EIP-712 digest, recovers the signatory with ecrecover, requires it non-zero, consumes its nonce and calls _delegate(signatory, delegatee). delegate (lines 113-116) calls _delegate(msg.sender, delegatee) with no signature. Votes taken by getPriorVotes decide submitVote in each spawning round. The contract has 73 tokens at the block, name Plantoid 14.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: ERC-1271: delegateBySig has no path for a signer with code; but delegate is a direct path for the same act.
- Ruled out: Permit: no permit or other ERC-20 signed function is in this code; the old note's solmate permit does not apply here.
- Ruled out: Separate issue: revealContent requires a signature from plantoidAddress, set once in init with no setter (0x7e6c..., an EOA at the block, also owner); that is a fixed-signer notice for its own card, not this one.
- Ruled out: Gas: ecrecover is called by Solidity with all gas, no fixed amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
