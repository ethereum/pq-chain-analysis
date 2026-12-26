---
id: burnwithfromminttokenpool-66d40e0d-ccip-commit-signers
format: 2
title: CCIP's USDM pool mints USDM on quantum-forgeable commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp mint USDM to any receiver; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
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
  - '0xdf85c8381954694e74abd07488f452b4c2cddfb3'
  is: true
  says: the router lists the off-ramp 0xdf85c838 for one of this pool's source chains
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
  source: '0x8dc27d621c41a32140e22e2a4daf1259639bae04'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 253
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: the v1.2 commit store recovers each commit signature with ECDSA
  for:
  - what
  - evidence-3
  - justification
- id: quorum
  source: '0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  lines: [219, 225]
  has: if (rs.length != expectedNumSignatures) revert WrongNumberOfSignatures();
  says: a commit report needs F+1 signatures (expectedNumSignatures is f + 1), so the mint needs that many signer keys
  for:
  - what
  - justification
- id: balance
  call: '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x66d40e0d2819a2264b2a61f5dd578573b9dedcec'
  is: 0
  says: the pool holds no USDM at block 26,700,000; a message mints new tokens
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
  - '4949039107694359620'
  - '0xefc4a18af59398ff23bfe7325f2401ad44286f4d'
  is: true
  says: the router also lists the v1.2 off-ramp 0xefc4a18a for another source chain
  for:
  - what
- id: supported
  call: "0x66d40e0d2819a2264b2a61f5dd578573b9dedcec"
  fn: isSupportedChain(uint64)(bool)
  args: ["4949039107694359620"]
  is: true
  says: "the pool supports the source chain whose off-ramp is checked"
  for: [what]
- id: uncursed
  call: "0x411de17f12d1a34ecc7f45f49844626267c75e81"
  fn: isCursed(bytes16)(bool)
  args: ["0x000000000000000044ae84d8e9a37444"]
  is: false
  says: "the RMN proxy does not curse that chain, so the mint is open"
  for: [what]
- id: usdm-unpaused
  call: "0x59d9356e565ab3a36dd77763fc0d87feaf85508c"
  fn: paused()(bool)
  is: false
  says: "USDM is not paused, so its mint runs"
  for: [what]
- id: rate-limit
  call: "0x66d40e0d2819a2264b2a61f5dd578573b9dedcec"
  fn: getCurrentInboundRateLimiterState(uint64)((uint128,uint32,bool,uint128,uint128))
  args: ["4949039107694359620"]
  is: [1000000000000000000000000, 1798112471, true, 1000000000000000000000000, 11600000000000000000]
  says: "the inbound limit for that chain is on: up to 1,000,000 USDM at once, refilling 11.6 USDM a second"
  for: [notes]
- id: registry-pool
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getPool(address)(address)
  args:
  - '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  is: '0x4109f7e577596432458f8d4dc2e78637428d5614'
  says: the CCIP registry names 0x4109f7e5 as the USDM pool, not this one
  for:
  - what
  - evidence-1
  - notes
- id: v12-pool1
  call: '0xdf85c8381954694e74abd07488f452b4c2cddfb3'
  fn: getPoolByDestToken(address)(address)
  args:
  - '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  is: '0x66d40e0d2819a2264b2a61f5dd578573b9dedcec'
  says: the v1.2 off-ramp 0xdf85c838 names this pool for USDM
  for:
  - what
  - evidence-2
  - notes
- id: v12-pool2
  call: '0xefc4a18af59398ff23bfe7325f2401ad44286f4d'
  fn: getPoolByDestToken(address)(address)
  args:
  - '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  is: '0x66d40e0d2819a2264b2a61f5dd578573b9dedcec'
  says: the v1.2 off-ramp 0xefc4a18a names this pool for USDM
  for:
  - what
  - evidence-2
  - notes
- id: v12-pool3
  call: '0x0af338f0e314c7551bce0ef516d46d855b0ee395'
  fn: getPoolByDestToken(address)(address)
  args:
  - '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  is: '0x66d40e0d2819a2264b2a61f5dd578573b9dedcec'
  says: the v1.2 off-ramp 0x0af338f0 names this pool for USDM
  for:
  - notes
- id: v12-pool4
  call: '0xb095900fb91db00e6abd247a5a5ad1cee3f20bf7'
  fn: getPoolByDestToken(address)(address)
  args:
  - '0x59d9356e565ab3a36dd77763fc0d87feaf85508c'
  is: '0x66d40e0d2819a2264b2a61f5dd578573b9dedcec'
  says: the v1.2 off-ramp 0xb095900f names this pool for USDM
  for:
  - notes
- id: offramp16-registry
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/offRamp/OffRamp.sol
  line: 671
  has: address localPoolAddress = ITokenAdminRegistry(i_tokenAdminRegistry).getPool(localToken);
  says: the 1.6 off-ramp asks the token admin registry which pool to call
  for:
  - what
  - evidence-1
  - notes
- id: offramp20-registry
  source: '0x408428bca0e24a25ac8baac1b70f64af257717c3'
  file: contracts/offRamp/OffRamp.sol
  line: 750
  has: address pool = ITokenAdminRegistry(i_tokenAdminRegistry).getPool(localToken);
  says: the 2.0 off-ramp asks the token admin registry which pool to call
  for:
  - what
  - evidence-1
  - notes
- id: v12-own-list
  source: '0xdf85c8381954694e74abd07488f452b4c2cddfb3'
  file: src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol
  lines: [527, 530]
  has: (bool success, address pool) = s_poolsByDestToken.tryGet(address(destToken));
  says: the v1.2 off-ramp looks the pool up in its own token list
  for:
  - what
  - notes
sources:
- who: "skylenet:T-01a274d6-b48a-72a4-bf82-b93ee2046de3"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "misilva73:be0f9cfd-4db2-4f1f-9a15-9b1349508c67, Claude"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Pool mints (BurnMintTokenPoolAbstract.sol:52) for router-listed off-ramps; off-ramp 0x26d3681d has RMN verification disabled for Base and Arbitrum, so 6 ecrecover'd OCR signers (F=5) decide the mint."
  claims: "12237cbd2946299d9c0c36238c24cd2a1120843d4845b545774993477d93d400"
- who: "misilva73:be0f9cfd-4db2-4f1f-9a15-9b1349508c67, Claude"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Pool mints via releaseOrMint (BurnMintTokenPoolAbstract.sol:52); router lists off-ramp 0x26d3681d, whose OCR commit uses ecrecover with F+1 signers (MultiOCR3Base.sol:288,318); path live at the block."
  claims: "82b8d7cfb2221f0d962e8efae3de7f611db90361d60c4febb68eecf307e9f849"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
- rmnremote-e8464c35-rotate-signer-before-migrating
---

## What happens

This pool mints USDM when a router-listed off-ramp delivers a message. The 1.6 and 2.0 off-ramps ask CCIP's registry, which names another pool; v1.2 off-ramps 0xdf85c838 and 0xefc4a18a keep their own list and name this pool. Quantum-forged ECDSA commit keys can mint USDM to a receiver.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x66d40e0d2819a2264b2a61f5dd578573b9dedcec#code) mints the message's amount to its receiver for a router-listed off-ramp; the 1.6 and 2.0 off-ramps ask CCIP's [registry](https://etherscan.io/address/0xb22764f98dd05c789929716d677382df22c05cb6#code), which names 0x4109f7e5 for USDM.
- The router lists [0xdf85c838](https://etherscan.io/address/0xdf85c8381954694e74abd07488f452b4c2cddfb3#code) and [0xefc4a18a](https://etherscan.io/address/0xefc4a18af59398ff23bfe7325f2401ad44286f4d#code); each v1.2 off-ramp's getPoolByDestToken names this pool for USDM.
- Their v1.2 commit stores [0x8dc27d62](https://etherscan.io/address/0x8dc27d621c41a32140e22e2a4daf1259639bae04#code) and [0x9b2eed6a](https://etherscan.io/address/0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749#code) recover each commit signature with ecrecover to a configured signer.

## Reviewer notes

### Mechanism

releaseOrMint(receiver, amount, remoteChainSelector) runs whenHealthy (the ARM proxy 0x411de17f must not be cursed) and onlyOffRamp (s_router.isOffRamp(selector, msg.sender)), consumes the inbound rate limit, then calls USDM.mint(receiver, amount) with the MINTER_ROLE it holds on USDM. The off-ramp executes messages from commit roots its OCR signers signed; the v1.2 commit stores 0x8dc27d62 and 0x9b2eed6a recover each signature with ecrecover (OCR2Base) and need F+1 distinct signers. Off-ramps 0x26d3681d and 0x408428bc ask CCIP's registry 0xb22764f9 in _releaseOrMintSingleToken; it names 0x4109f7e5 for USDM, not this pool, so they cannot reach it. Version 1.2 off-ramps 0xdf85c838 and 0xefc4a18a keep their own pool list and getPoolByDestToken(USDM) returns this pool. The pool's owner 0x44835bbb sets its router (setRouter, line 115) and rate limits.

### Checks

- eth_getCode at block 26,700,000: 11,549 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify/Blockscout/Routescan for 0x66d40e0d2819a2264b2a61f5dd578573b9dedcec: verified, name BurnWithFromMintTokenPool
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- The related RMN card (0xe8464c35) is RMNRemote 1.6.0; the proxy this pool reads answers 0x0b047953 (RMN 2.1.0), which has no card of its own.
- The router also lists v1.2 off-ramps 0x0af338f0 and 0xb095900f; each getPoolByDestToken(USDM) returns this pool. The 1.6 and 2.0 off-ramps ask the registry, which names 0x4109f7e5 for USDM.
- Rated MEDIUM: a forged commit report mints USDM, and the fix is new commit verification in CCIP plus a router or pool change, so several parties act.

- Second reading (#2690): the source chain is supported and not cursed, USDM is not paused, and the inbound rate limiter is on (capacity 1,000,000 USDM, 11.6 USDM a second), set by the pool's owner; it bounds a forged mint per window, it does not stop one. MEDIUM holds, as for the other CCIP pool cards.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26615000.
- 2026-12-14: confirmed by a second reader (#2690); supported chain, curse, USDM pause and rate limiter added as checks; MEDIUM kept.
- 2026-12-26: corrected the reaching off-ramps to the v1.2 ones 0xdf85c838 and 0xefc4a18a, pointed recover and quorum at their commit stores 0x8dc27d62 and 0x9b2eed6a, and re-read every check at block 26,700,000 (#2690).
