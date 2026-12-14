---
id: burnwithfromminttokenpool-66d40e0d-ccip-commit-signers
format: 2
title: CCIP's USDM pool mints USDM on quantum-forgeable commit signatures
status: candidate
severity: MEDIUM
justification: Forged commit signatures let an off-ramp mint USDM to any receiver; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-12
block: 26615000
contract:
  address: "0x66d40e0d2819a2264b2a61f5dd578573b9dedcec"
  name: "BurnWithFromMintTokenPool"
  project: mountain-protocol
  label:
  code: verified
  code_url: https://etherscan.io/address/0x66d40e0d2819a2264b2a61f5dd578573b9dedcec#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move CCIP commit reports to post-quantum signatures, or point the pool at a router whose off-ramps check them.
evidence_level: source
checks:
- id: mint
  source: '0x66d40e0d2819a2264b2a61f5dd578573b9dedcec'
  file: src/v0.8/ccip/pools/BurnMintTokenPoolAbstract.sol
  line: 52
  has: IBurnMintERC20(address(i_token)).mint(receiver, amount);
  says: releaseOrMint mints the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
- id: offramp-only
  source: '0x66d40e0d2819a2264b2a61f5dd578573b9dedcec'
  file: src/v0.8/ccip/pools/TokenPool.sol
  line: 267
  has: if (!s_router.isOffRamp(remoteChainSelector, msg.sender)) revert CallerIsNotARampOnRouter(msg.sender);
  says: only an off-ramp the router lists for that source chain may mint
  for:
  - what
  - evidence-1
- id: token
  call: '0x66d40e0d2819a2264b2a61f5dd578573b9dedcec'
  fn: getToken()(address)
  is: '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  says: the pool mints the token at 0x59d9356e
  for:
  - what
- id: name
  call: '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  fn: name()(string)
  is: Mountain Protocol USD
  says: that token's name names Mountain Protocol
  for:
  - project
  - what
- id: minter
  call: '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x66d40e0d2819a2264b2a61f5dd578573b9dedcec'
  is: true
  says: the pool holds USDM's MINTER_ROLE, so a delivered message mints new USDM
  for:
  - what
  - justification
- id: router
  call: '0x66d40e0d2819a2264b2a61f5dd578573b9dedcec'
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
  - '15971525489660198786'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: the router lists the off-ramp 0x26d3681d for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: arm
  call: '0x66d40e0d2819a2264b2a61f5dd578573b9dedcec'
  fn: getArmProxy()(address)
  is: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the pool reads its curse state from the ARM proxy at 0x411de17f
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
  - evidence-3
  - justification
- id: quorum
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 288
  has: if (rs.length != configInfo.F + 1) revert WrongNumberOfSignatures();
  says: a commit report needs F+1 signatures, so the mint needs that many signer keys
  for:
  - what
  - justification
- id: balance
  call: '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x66d40e0d2819a2264b2a61f5dd578573b9dedcec'
  is: 0
  says: the pool holds no USDM at block 26,615,000; a message mints new tokens
  for:
  - what
- id: owner
  call: '0x66d40e0d2819a2264b2a61f5dd578573b9dedcec'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the pool's owner, who can set its router, is 0x44835bbb
  for:
  - action
- id: set-router
  source: '0x66d40e0d2819a2264b2a61f5dd578573b9dedcec'
  file: src/v0.8/ccip/pools/TokenPool.sol
  line: 115
  has: function setRouter(address newRouter) public onlyOwner {
  says: the owner sets which router the pool trusts
  for:
  - action
- id: ramp2
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '15971525489660198786'
  - '0x408428bca0e24a25ac8baac1b70f64af257717c3'
  is: true
  says: the router also lists the OffRamp 2.0 at 0x408428bc for the same source chain
  for:
  - what
sources:
- who: "skylenet:T-01a274d6-b48a-72a4-bf82-b93ee2046de3"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews: []
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
- rmnremote-e8464c35-rotate-signer-before-migrating
---

## What happens

This pool mints USDM when an off-ramp the CCIP router lists for a source chain delivers a message. The off-ramp accepts commit reports on ECDSA signatures of its signers, so a quantum attacker who derives enough of them can mint USDM to any receiver.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x66d40e0d2819a2264b2a61f5dd578573b9dedcec#code) mints the message's amount to its receiver, and only for an off-ramp the router lists.
- The router lists [off-ramp 0x26d3681d](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) for one of this pool's source chains.
- That off-ramp [recovers each commit signature with ecrecover](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) to a configured signer.

## Reviewer notes

### Mechanism

releaseOrMint(receiver, amount, remoteChainSelector) runs whenHealthy (the ARM proxy 0x411de17f must not be cursed) and onlyOffRamp (s_router.isOffRamp(selector, msg.sender)), consumes the inbound rate limit, then calls USDM.mint(receiver, amount) with the MINTER_ROLE it holds on USDM. The off-ramp executes messages from commit roots its OCR signers signed; MultiOCR3Base recovers each signature with ecrecover and needs F+1 distinct signers. The router lists the OffRamp 2.0 at 0x408428bc for the same source chain, which verifies messages through its CCV; either off-ramp's delivery runs the same mint. The pool's owner 0x44835bbb sets its router (setRouter, line 115) and rate limits.

### Checks

- eth_getCode at block 26,615,000: 11,549 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,615,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify/Blockscout/Routescan for 0x66d40e0d2819a2264b2a61f5dd578573b9dedcec: verified, name BurnWithFromMintTokenPool
- value at block 26,615,000: 0.00 ETH + 0 priced tokens = $0
- The related RMN card (0xe8464c35) is RMNRemote 1.6.0; the proxy this pool reads answers 0x0b047953 (RMN 2.1.0), which has no card of its own.
- Inbound rate limits were not read; the other source chains' off-ramps were not read.
- Rated MEDIUM: a forged commit report mints USDM, and the fix is new commit verification in CCIP plus a router or pool change, so several parties act.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26615000.

