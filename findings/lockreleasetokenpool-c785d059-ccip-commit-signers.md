---
id: lockreleasetokenpool-c785d059-ccip-commit-signers
format: 2
title: CCIP's WLFI pool releases WLFI on signer keys a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0xc785d05961b3c537cac11f1d496876a255f6d650"
  name: "LockReleaseTokenPool"
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc785d05961b3c537cac11f1d496876a255f6d650#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5be9a4959308a0d0c7bc0870e319314d8d957dbb"
value:
  usd: 9611165
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move CCIP commit reports to post-quantum signatures, or point the pool at a router whose off-ramps check them.
evidence_level: source
checks:
- id: release
  source: '0xc785d05961b3c537cac11f1d496876a255f6d650'
  file: LockReleaseTokenPool.sol
  line: 74
  has: getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);
  says: releaseOrMint pays the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: validate
  source: '0xc785d05961b3c537cac11f1d496876a255f6d650'
  file: LockReleaseTokenPool.sol
  line: 67
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0xc785d05961b3c537cac11f1d496876a255f6d650'
  file: TokenPool.sol
  line: 231
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: router
  call: '0xc785d05961b3c537cac11f1d496876a255f6d650'
  fn: getRouter()(address)
  is: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  says: the pool trusts the CCIP router at 0x80226fc0
  for:
  - what
  - evidence-1
- id: ramp
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '124615329519749607'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: 'true'
  says: the router lists the off-ramp 0x26d3681d for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: recover
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 318
  has: address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: that off-ramp accepts commit reports on ECDSA signatures of its signers
  for:
  - what
  - evidence-1
  - justification
- id: owner
  call: '0xc785d05961b3c537cac11f1d496876a255f6d650'
  fn: owner()(address)
  is: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  says: the pool's owner, who can set its router, is 0x5be9a495
  for:
  - evidence-3
  - action
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for WLFI
  for:
  - project
- id: held
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: balanceOf(address)(uint256)
  args: 
  - '0xc785d05961b3c537cac11f1d496876a255f6d650'
  is: 1269514659023114456379702547
  says: "the pool holds 1,269,514,659 WLFI"
  for:
  - what
  - notes
- id: limit
  call: '0xc785d05961b3c537cac11f1d496876a255f6d650'
  data: '0xaf58d59f0000000000000000000000000000000000000000000000009d70576d8e253bcf'
  is: '0x000000000000000000000000000000000000000001c6f307be4c469000000000000000000000000000000000000000000000000000000000000000006b1a46630000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000001c6f307be4c46900000000000000000000000000000000000000000000000000000015915d5771370200000'
  says: "its inbound limit for that chain lets out 550,000,000 WLFI now and refills 549,996,480 a day"
  for:
  - what
  - notes
- id: ramp-widest
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args: 
  - '11344663589394136015'
  - '0x7afe7088aff57173565f4b034167643aa8b9171c'
  is: true
  says: "the router lists off-ramp 0x7afe7088 for that chain, 11344663589394136015"
  for:
  - what
  - notes
- id: store-widest
  call: '0x7afe7088aff57173565f4b034167643aa8b9171c'
  data: '0x06285c69'
  is: '0x00000000000000000000000087c55d48df6ef7b08153ab079e76bfecbb793d7500000000000000000000000000000000000000000000000045849994fc9c7b150000000000000000000000000000000000000000000000009d70576d8e253bcf0000000000000000000000000bf40b034872d0b364f3dcec04c7434a4da1c8d90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81'
  says: "that off-ramp's commit store is 0x87c55d48, which has its own card"
  for:
  - notes
- id: pays
  call: '0xc785d05961b3c537cac11f1d496876a255f6d650'
  data: '0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000001c6f307be4c469000000000000000000000000000000000da5e1988097297dcdc1f90d4dfe7909e847cbef60000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a92261171d09aea90bbf86c75a7322519f014c7800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7afe7088aff57173565f4b034167643aa8b9171c'
  is: '0x000000000000000000000000000000000000000001c6f307be4c469000000000'
  says: "on the off-ramp's word the pool pays 550,000,000 WLFI to an account the message names"
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release, validate, onlyramp, router and ramp show only router-listed off-ramps release; recover shows that off-ramp commits on ECDSA signatures; owner backs the fix"
  claims: "99991d785632c146a00ca969870576b249b2d20a4f8c40d48005feb89d7cec11"
- who: "skylenet:T-01a260d3-894a-76fa-a9ed-77ecb5df83c6, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: releaseOrMint accepts only a router-listed off-ramp for a supported lane, that off-ramp commits roots on ECDSA signers, and the pool pays the receiver; no other card covers this address."
  claims: "17bf30505e5968afad70c4df4985bb99d8e6576fe93deadc01a107ba6d09b135"
- who: "skylenet:T-01a2b5b1-f0d3-71fc-a293-2720947fe023, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint pays on an off-ramp the router lists, whose messages rest on the commit store's ECDSA signers; limit, ramp-widest and pays read the widest lane and simulate its release at the block"
  claims: "a9050f3bb89e53da118e240049d6be8708646f6b9aa2930b8a7875da688b5250"
related:
- offramp-26d3681d-commit-signer-quorum
- lockreleasetokenpool-1b7492c3-ccip-commit-signers
---

## What happens

This pool holds the WLFI that CCIP users send from Ethereum and pays it out when an off-ramp on Chainlink's router delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. The widest limit lets out 550 million at once and 550 million more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xc785d05961b3c537cac11f1d496876a255f6d650#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which checks commit signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0xc785d05961b3c537cac11f1d496876a255f6d650#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x5be9a4959308a0d0c7bc0870e319314d8d957dbb) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint(releaseOrMintIn) calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain (_onlyOffRamp, router.isOffRamp), the risk-management proxy must not curse the chain, and the inbound rate limit must allow the amount; it then safeTransfers the amount to the receiver. The CCIP OffRamp 0x26d3681d (one of the off-ramps the router lists for this pool's lanes) executes messages from roots committed by MultiOCR3Base, which recovers each commit signature with ecrecover and needs F+1 distinct signers. The router's owner (Chainlink's timelock) sets which off-ramps count; the pool's owner sets its router and rate limits.

### Checks

- eth_getCode at block 26,598,000: 19,030 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,598,000: 0x5be9a4959308a0d0c7bc0870e319314d8d957dbb
- Sourcify/Blockscout for 0xc785d05961b3c537cac11f1d496876a255f6d650: verified, name LockReleaseTokenPool
- value at block 26,598,000: 0.00 ETH + 1 priced token = $9,611,165
- Value: the header's $9,611,165 counts priced tokens held; the pool's WLFI is the value at risk.
- The off-ramp's own cards cover its commit check (same pattern, MEDIUM); this card covers what the pool pays out on it. No card or review row on this address before.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).
- Inbound limits by source chain (most at once, a day), read at the block on the 2 the router lists an off-ramp for: 0.0006, 0.0005; 550,000,000, 549,996,480. The pool holds 1,269,514,659 WLFI; the release on the widest lane, 11344663589394136015, was simulated. Off-ramp 0x7afe7088 takes its roots from commit store 0x87c55d48, which checks ECDSA signatures (its own card).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: checked at block 26,598,000 and moved to findings.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
