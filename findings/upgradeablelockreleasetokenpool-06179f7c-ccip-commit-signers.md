---
id: upgradeablelockreleasetokenpool-06179f7c-ccip-commit-signers
format: 2
title: CCIP's GHO pool releases GHO on signer keys a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x06179f7c1be40863405f374e7f5f8806c728660a"
  name: "UpgradeableLockReleaseTokenPool"
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0x06179f7c1be40863405f374e7f5f8806c728660a#code
  proxy_of: "0x2ce400703dacc37b7edfa99d228b8e70a4d3831b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb54f773211331f3889b74624d341e49328e83473"
value:
  usd: 129705550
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
  source: '0x2ce400703dacc37b7edfa99d228b8e70a4d3831b'
  file: UpgradeableLockReleaseTokenPool.sol
  line: 140
  has: getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);
  says: releaseOrMint pays the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: validate
  source: '0x2ce400703dacc37b7edfa99d228b8e70a4d3831b'
  file: UpgradeableLockReleaseTokenPool.sol
  line: 131
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0x2ce400703dacc37b7edfa99d228b8e70a4d3831b'
  file: UpgradeableTokenPool.sol
  line: 208
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: router
  call: '0x06179f7c1be40863405f374e7f5f8806c728660a'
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
  - '9335212494177455608'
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
  call: '0x06179f7c1be40863405f374e7f5f8806c728660a'
  fn: owner()(address)
  is: '0x5300a1a15135ea4dc7ad5a167152c01efc9b192a'
  says: the pool's owner, who can set its router, is 0x5300a1a1
  for:
  - evidence-3
  - action
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for GHO
  for:
  - project
- id: held
  call: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  fn: balanceOf(address)(uint256)
  args: 
  - '0x06179f7c1be40863405f374e7f5f8806c728660a'
  is: 129746939536020168358833789
  says: "the pool holds 129,746,940 GHO"
  for:
  - what
  - notes
- id: limit
  call: '0x06179f7c1be40863405f374e7f5f8806c728660a'
  data: '0xaf58d59f00000000000000000000000000000000000000000000000044ae84d8e9a37444'
  is: '0x0000000000000000000000000000000000000000000422ca8b0a00a425000000000000000000000000000000000000000000000000000000000000006b1a466300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000422ca8b0a00a42500000000000000000000000000000000000000000000000000003635c9adc5dea00000'
  says: "its inbound limit for that chain lets out 5,000,000 GHO now and refills 86,400,000 a day"
  for:
  - what
  - notes
- id: ramp-widest
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args: 
  - '4949039107694359620'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: "the router lists off-ramp 0x26d3681d for that chain, 4949039107694359620"
  for:
  - what
  - notes
- id: pays
  call: '0x06179f7c1be40863405f374e7f5f8806c728660a'
  data: '0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000044ae84d8e9a37444000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000422ca8b0a00a42500000000000000000000000000000040d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000026329558f08cbb40d6a4cca0e0c67b29d64a8c5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: '0x0000000000000000000000000000000000000000000422ca8b0a00a425000000'
  says: "on the off-ramp's word the pool pays 5,000,000 GHO to an account the message names"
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
  claims: "c65ad2bfe91e4bdb2b7e9e983a282c9746c5fd536fbf3b41bb6aa4dff4da3676"
- who: "skylenet:T-01a260d3-894a-76fa-a9ed-77ecb5df83c6, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: releaseOrMint accepts only a router-listed off-ramp for a supported lane, that off-ramp commits roots on ECDSA signers, and the pool pays the receiver; the proxy is upgradeable and no other card covers it."
  claims: "62a2a4c302469c33094feb87176981168f5244d15e78ebaee6de35caf223d8b8"
- who: "skylenet:T-01a2b5b1-f0d3-71fc-a293-2720947fe023, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint pays on an off-ramp the router lists, whose messages rest on the commit store's ECDSA signers; limit, ramp-widest and pays read the widest lane and simulate its release at the block"
  claims: "2142744963caec9dd0503fe19f1bb40e24d939a0d584e5273e6c59750ac9e169"
related:
- offramp-26d3681d-commit-signer-quorum
- lockreleasetokenpool-1b7492c3-ccip-commit-signers
---

## What happens

This pool holds the GHO that CCIP users send from Ethereum and pays it out when an off-ramp on Chainlink's router delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. The widest limit lets out 5 million at once and 86.4 million more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x2ce400703dacc37b7edfa99d228b8e70a4d3831b#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which checks commit signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x2ce400703dacc37b7edfa99d228b8e70a4d3831b#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x5300a1a15135ea4dc7ad5a167152c01efc9b192a) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint(releaseOrMintIn) calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain (_onlyOffRamp, router.isOffRamp), the risk-management proxy must not curse the chain, and the inbound rate limit must allow the amount; it then safeTransfers the amount to the receiver. The CCIP OffRamp 0x26d3681d (one of the off-ramps the router lists for this pool's lanes) executes messages from roots committed by MultiOCR3Base, which recovers each commit signature with ecrecover and needs F+1 distinct signers. The router's owner (Chainlink's timelock) sets which off-ramps count; the pool's owner sets its router and rate limits.

### Checks

- eth_getCode at block 26,598,000: 1,166 bytes
- EIP-1967 implementation slot at block 26,598,000: 0x2ce400703dacc37b7edfa99d228b8e70a4d3831b
- EIP-1967 admin slot at block 26,598,000: 0xb54f773211331f3889b74624d341e49328e83473
- Sourcify/Blockscout for 0x06179f7c1be40863405f374e7f5f8806c728660a: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x2ce400703dacc37b7edfa99d228b8e70a4d3831b: verified, name UpgradeableLockReleaseTokenPool
- value at block 26,598,000: 0.00 ETH + 1 priced token = $129,705,550
- Value: the header's $129,705,550 counts priced tokens held; the pool's GHO is the value at risk.
- The off-ramp's own cards cover its commit check (same pattern, MEDIUM); this card covers what the pool pays out on it. No card or review row on this address before.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).
- Inbound limits by source chain (most at once, a day), read at the block on the 9 the router lists an off-ramp for: 5,000,000, 86,400,000 (on 9 chains). The pool holds 129,746,940 GHO; the release on the widest lane, 4949039107694359620, was simulated.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: checked at block 26,598,000 and moved to findings.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
