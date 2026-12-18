---
id: blahblahnft-769c2719-signed-shortcut-lost
format: 2
title: BlahBlahNFT holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way to delegate votes is lost; holders can still call delegate themselves.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x769c27199c78cbede0f6e7655ec3f3d9507fd908'
  name: BlahBlahNFT
  code: verified
  code_url: https://etherscan.io/address/0x769c27199c78cbede0f6e7655ec3f3d9507fd908#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf0c5988fee06c40a974141b1fd0b5bf173cb199d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to delegate with a direct call instead of a signed delegation.
evidence_level: source
checks:
- id: bysig
  source: '0x769c27199c78cbede0f6e7655ec3f3d9507fd908'
  file: BlahBlahNFT.sol
  line: 2290
  has: function delegateBySig(
  says: the contract has a signed delegation function
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x769c27199c78cbede0f6e7655ec3f3d9507fd908'
  file: BlahBlahNFT.sol
  line: 2299
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: use-signer
  source: '0x769c27199c78cbede0f6e7655ec3f3d9507fd908'
  file: BlahBlahNFT.sol
  line: 2310
  has: _delegate(signer, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: direct
  source: '0x769c27199c78cbede0f6e7655ec3f3d9507fd908'
  file: BlahBlahNFT.sol
  lines:
  - 2282
  - 2285
  has: _delegate(account, delegatee);
  says: delegate lets the caller delegate its own votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-call
  call: '0x769c27199c78cbede0f6e7655ec3f3d9507fd908'
  fn: delegate(address)()
  args:
  - '0xf0c5988fee06c40a974141b1fd0b5bf173cb199d'
  from: '0xf0c5988fee06c40a974141b1fd0b5bf173cb199d'
  is: []
  says: a direct delegate call by a holder succeeds at the block
  for:
  - action
  - justification
- id: units
  source: '0x769c27199c78cbede0f6e7655ec3f3d9507fd908'
  file: BlahBlahNFT.sol
  line: 2449
  has: return balanceOf(account);
  says: a holder's votes are its NFT balance
  for:
  - what
- id: minted
  call: '0x769c27199c78cbede0f6e7655ec3f3d9507fd908'
  fn: currentId()(uint256)
  is: 11
  says: ten NFTs have been minted (ids 1 to 10)
  for:
  - what
- id: owner-bal
  call: '0x769c27199c78cbede0f6e7655ec3f3d9507fd908'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf0c5988fee06c40a974141b1fd0b5bf173cb199d'
  is: 10
  says: the owner holds all ten NFTs
  for:
  - what
- id: owner-dels
  call: '0x769c27199c78cbede0f6e7655ec3f3d9507fd908'
  fn: delegates(address)(address)
  args:
  - '0xf0c5988fee06c40a974141b1fd0b5bf173cb199d'
  is: '0x0000000000000000000000000000000000000000'
  says: the owner, who holds every NFT, has not delegated its votes
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-769c2719, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BlahBlahNFT: delegateBySig accepts only the holder''s ECDSA signature (no ERC-1271); delegate
    stays open. 10 NFTs, all held by the owner. LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "52598de666bcf569ea8ff6ec5ea5b5c7a0d9ccc86ae42932ae103435847141ff"
related: []
---

## What happens

BlahBlahNFT counts each held NFT as one vote; a holder delegates them by an ECDSA signature or by calling delegate itself. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. Ten NFTs exist; the owner holds all ten and has not delegated their votes.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x769c27199c78cbede0f6e7655ec3f3d9507fd908#code) recovers the signer with ECDSA and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (lines 2290-2311) requires block.timestamp <= expiry (the signer's own deadline), recovers the signer from an EIP-712 digest with ECDSA.recover (line 2299), requires the signer's nonce (line 2309) and calls _delegate(signer, delegatee). There is no pause flag, role or other guard on the path. delegate (lines 2282-2285) calls _delegate for msg.sender with no guard, so a holder whose account has real code can still delegate by a direct call. Voting units are the holder's NFT balance (line 2449). At the block currentId is 11 (ten NFTs minted by devReserve), the owner holds all ten, delegates(owner) is zero and getVotes(owner) is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: delegateBySig has none; it recovers with ECDSA only (lines 2290-2311).
- Ruled out: a guard that closes the signed path: only the signer's own expiry and nonce stand on it; no pause or owner switch touches delegateBySig.
- Ruled out: a rated issue: nothing is locked or paid on the signature, and the recovery uses the library call with all gas, not a fixed amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
