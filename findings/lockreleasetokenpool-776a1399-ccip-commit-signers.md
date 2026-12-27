---
id: lockreleasetokenpool-776a1399-ccip-commit-signers
format: 2
title: CCIP's MNT pool releases MNT on quantum-forgeable commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x776a13999b56b7a1891eb0e54b0762480e1abe48"
  name: "LockReleaseTokenPool"
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0x776a13999b56b7a1891eb0e54b0762480e1abe48#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
value:
  usd: 0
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
  source: '0x776a13999b56b7a1891eb0e54b0762480e1abe48'
  file: node_modules/@chainlink/contracts-ccip/contracts/pools/LockReleaseTokenPool.sol
  line: 39
  has: i_token.safeTransfer(receiver, amount);
  says: releaseOrMint pays the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: validate
  source: '0x776a13999b56b7a1891eb0e54b0762480e1abe48'
  file: node_modules/@chainlink/contracts-ccip/contracts/pools/TokenPool.sol
  line: 243
  has: _validateReleaseOrMint(releaseOrMintIn, localAmount);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0x776a13999b56b7a1891eb0e54b0762480e1abe48'
  file: node_modules/@chainlink/contracts-ccip/contracts/pools/TokenPool.sol
  line: 301
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: token
  call: '0x776a13999b56b7a1891eb0e54b0762480e1abe48'
  fn: getToken()(address)
  is: '0x3c3a81e81dc49a522a592e7622a7e711c06bf354'
  says: the pool pays out the token at 0x3c3a81e8
  for:
  - what
- id: symbol
  call: '0x3c3a81e81dc49a522a592e7622a7e711c06bf354'
  fn: symbol()(string)
  is: MNT
  says: that token answers symbol MNT
  for:
  - what
- id: balance
  call: '0x3c3a81e81dc49a522a592e7622a7e711c06bf354'
  fn: balanceOf(address)(uint256)
  args:
  - '0x776a13999b56b7a1891eb0e54b0762480e1abe48'
  is: 5458415626890360010245429
  says: the pool holds 5,458,416 MNT at block 26,590,000
  for:
  - what
- id: chain
  call: '0x776a13999b56b7a1891eb0e54b0762480e1abe48'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '2442541497099098535'
  is: true
  says: the pool accepts transfers from source chain 2442541497099098535
  for:
  - what
  - evidence-1
- id: router
  call: '0x776a13999b56b7a1891eb0e54b0762480e1abe48'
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
  - '2442541497099098535'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: the router lists the off-ramp 0x26d3681d for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: rmn-proxy
  call: '0x776a13999b56b7a1891eb0e54b0762480e1abe48'
  fn: getRmnProxy()(address)
  is: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the pool reads its curse state from the RMN proxy at 0x411de17f
  for:
  - what
- id: uncursed
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: isCursed(bytes16)(bool)
  args:
  - '0x000000000000000021e5a68cebbe19a7'
  is: false
  says: the RMN does not curse the lane, so a release can run at block
  for:
  - what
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
  call: '0x776a13999b56b7a1891eb0e54b0762480e1abe48'
  fn: owner()(address)
  is: '0x4e59e778a0fb77fbb305637435c62faed9aed40f'
  says: the pool's owner, who can set its router, is 0x4e59e778
  for:
  - evidence-3
  - action
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for MNT
  for:
  - project
- id: limit
  call: '0x776a13999b56b7a1891eb0e54b0762480e1abe48'
  data: '0xaf58d59f00000000000000000000000000000000000000000000000021e5a68cebbe19a7'
  is: '0x00000000000000000000000000000000000000000000d3c21bcecceda1000000000000000000000000000000000000000000000000000000000000006b18cd6b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000d3c21bcecceda100000000000000000000000000000000000000000000000000010f0cf064dd59200000'
  says: "its inbound limit for that chain lets out 1,000,000 MNT now and refills 432,000,000 a day"
  for:
  - what
  - notes
- id: pays
  call: '0x776a13999b56b7a1891eb0e54b0762480e1abe48'
  data: '0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000021e5a68cebbe19a7000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d3c21bcecceda10000000000000000000000000000003c3a81e81dc49a522a592e7622a7e711c06bf3540000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f2bc410fad9fc3140c4cded7c6e5bd56ac292c9300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: '0x00000000000000000000000000000000000000000000d3c21bcecceda1000000'
  says: "on the off-ramp's word the pool pays 1,000,000 MNT to an account the message names"
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a268f4-f8c2-726d-b3f5-8e60ecb94c33, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: releaseOrMint pays out after the router-listed off-ramp validates, the lane is uncursed at block, and the off-ramp's commit quorum recovers ECDSA signatures with ecrecover; the owner can change the router, so MEDIUM fits."
  claims: "696bcb2c4349cc5b81ed27c57ce801f1dd86ce70e3b56e2d6155c8930e1182bf"
- who: "skylenet:T-01a2b5b1-f0d3-71fc-a293-2720947fe023, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint pays on an off-ramp the router lists, whose messages rest on the commit store's ECDSA signers; limit, ramp-widest and pays read the widest lane and simulate its release at the block"
  claims: "aae71b759c4eee7a18f5fed04b390cc216def2870701655cc057445374eb2e5b"
related:
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This pool holds the MNT that CCIP users send from Ethereum and pays it out when an off-ramp the router lists delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. The widest limit lets out 1 million at once and 432 million more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x776a13999b56b7a1891eb0e54b0762480e1abe48#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which checks commit signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x776a13999b56b7a1891eb0e54b0762480e1abe48#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x4e59e778a0fb77fbb305637435c62faed9aed40f#code) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint(releaseOrMintIn) calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain (_onlyOffRamp, router.isOffRamp), the risk-management proxy must not curse the chain, and the inbound rate limit must allow the amount; it then safeTransfers the amount to the receiver. The CCIP OffRamp 0x26d3681d (one of the off-ramps the router lists for this pool's lanes) executes messages from roots committed by MultiOCR3Base, which recovers each commit signature with ecrecover and needs F+1 distinct signers. The router's owner (Chainlink's timelock) sets which off-ramps count; the pool's owner sets its router and rate limits.

### Checks

- eth_getCode at block 26,590,000: 13,680 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x4e59e778a0fb77fbb305637435c62faed9aed40f
- Sourcify/Blockscout for 0x776a13999b56b7a1891eb0e54b0762480e1abe48: verified, name LockReleaseTokenPool
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The header's $0 counts priced tokens only: the pool holds 5,458,416 MNT (the balance check), which tools/tokens.json does not price.
- No card or review row on this address before.
- Inbound limits by source chain (most at once, a day), read at the block on the 2 the router lists an off-ramp for: 1,000,000, 432,000,000 (on 2 chains). The pool holds 5,458,416 MNT; the release on the widest lane, 2442541497099098535, was simulated.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
