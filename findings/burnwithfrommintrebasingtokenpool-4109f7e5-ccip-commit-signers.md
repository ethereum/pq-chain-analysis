---
id: burnwithfrommintrebasingtokenpool-4109f7e5-ccip-commit-signers
format: 2
title: CCIP's rebasing USDM pool mints USDM on quantum-forgeable commit signatures
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint USDM; its admin can move the mint right to a safer bridge, once one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-12
block: 26615000
contract:
  address: "0x4109f7e577596432458f8d4dc2e78637428d5614"
  name: "BurnWithFromMintRebasingTokenPool"
  project: mountain-protocol
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4109f7e577596432458f8d4dc2e78637428d5614#code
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
action: "Give the mint right to a bridge contract that checks post-quantum signatures, point the other chains at it, then revoke this one."
evidence_level: source
checks:
- id: give-right
  call: "0x59d9356e565ab3a36dd77763fc0d87feaf85508c"
  data: "0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000001111111111111111111111111111111111111111"
  from: "0x313d5b7efdcd84e8a52d425282b03860e9354d74"
  is: "0x"
  says: "the token's admin may give the mint right to another contract"
  for: [justification, action, notes]
- id: take-right
  call: "0x59d9356e565ab3a36dd77763fc0d87feaf85508c"
  data: "0xd547741f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000004109f7e577596432458f8d4dc2e78637428d5614"
  from: "0x313d5b7efdcd84e8a52d425282b03860e9354d74"
  is: "0x"
  says: "and may take it from this pool"
  for: [justification, action, notes]
- id: give-right-other
  call: "0x59d9356e565ab3a36dd77763fc0d87feaf85508c"
  data: "0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000001111111111111111111111111111111111111111"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "anyone else is refused"
  for: [notes]
- id: other-chains
  ref: https://github.com/ethereum/pq-chain-analysis/blob/6a31d2ca3be444fb1f0c39dff51b3589ea855673/shared-infrastructure/other-chains.md
  says: "who owns the pools and tokens on the other chains, read once on 2027-01-02"
  for: [notes]
- id: mint
  source: '0x4109f7e577596432458f8d4dc2e78637428d5614'
  file: src/v0.8/ccip/pools/BurnWithFromMintRebasingTokenPool.sol
  line: 36
  has: IBurnMintERC20(address(i_token)).mint(releaseOrMintIn.receiver, releaseOrMintIn.amount);
  says: releaseOrMint mints the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
- id: validate
  source: '0x4109f7e577596432458f8d4dc2e78637428d5614'
  file: src/v0.8/ccip/pools/BurnWithFromMintRebasingTokenPool.sol
  line: 31
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: offramp-only
  source: '0x4109f7e577596432458f8d4dc2e78637428d5614'
  file: src/v0.8/ccip/pools/TokenPool.sol
  line: 384
  has: if (!s_router.isOffRamp(remoteChainSelector, msg.sender)) revert CallerIsNotARampOnRouter(msg.sender);
  says: only an off-ramp the router lists for that source chain may mint
  for:
  - what
  - evidence-1
- id: token
  call: '0x4109f7e577596432458f8d4dc2e78637428d5614'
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
  - '0x4109f7e577596432458f8d4dc2e78637428d5614'
  is: true
  says: the pool holds USDM's MINTER_ROLE, so a delivered message mints new USDM
  for:
  - what
  - justification
- id: router
  call: '0x4109f7e577596432458f8d4dc2e78637428d5614'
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
  - '4949039107694359620'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: the router lists the off-ramp 0x26d3681d for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: rmn
  call: '0x4109f7e577596432458f8d4dc2e78637428d5614'
  fn: getRmnProxy()(address)
  is: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the pool reads its curse state from the RMN proxy at 0x411de17f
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
  - '0x4109f7e577596432458f8d4dc2e78637428d5614'
  is: 0
  says: the pool holds no USDM at block 26,615,000; a message mints new tokens
  for:
  - what
- id: owner
  call: '0x4109f7e577596432458f8d4dc2e78637428d5614'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the pool's owner, who can set its router, is 0x44835bbb
  for:
  - action
- id: set-router
  source: '0x4109f7e577596432458f8d4dc2e78637428d5614'
  file: src/v0.8/ccip/pools/TokenPool.sol
  line: 133
  has: function setRouter(address newRouter) public onlyOwner {
  says: the owner sets which router the pool trusts
  for:
  - action
- id: ramp2
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '4949039107694359620'
  - '0x408428bca0e24a25ac8baac1b70f64af257717c3'
  is: true
  says: the router also lists the OffRamp 2.0 at 0x408428bc for the same source chain
  for:
  - what
- id: supported
  call: "0x4109f7e577596432458f8d4dc2e78637428d5614"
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
  call: "0x4109f7e577596432458f8d4dc2e78637428d5614"
  fn: getCurrentInboundRateLimiterState(uint64)((uint128,uint32,bool,uint128,uint128))
  args: ["4949039107694359620"]
  is: [1000000000000000000000000, 1797088667, true, 1000000000000000000000000, 11600000000000000000]
  says: "the inbound limit for that chain is on: up to 1,000,000 USDM at once, refilling 11.6 USDM a second"
  for: [notes]
- id: admin-need
  call: "0x313d5b7efdcd84e8a52d425282b03860e9354d74"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the admin 0x313d5b7e is a Safe that needs four signatures"
  for: [notes, action]
- id: admin-owners
  call: "0x313d5b7efdcd84e8a52d425282b03860e9354d74"
  fn: "getOwners()(address[])"
  is: ["0x2775b298a027d6b40470d89bed5afae7bc7f909e", "0x7a6b540855760de502e898bb65550796a24e1ae7", "0x1712a7e99226805bd7dea080efe06adaa7e329fc", "0x8ddf9731180f1e1d5a146aa810002d728d35f629", "0x04c097df5acb7d1953dcf766aa18d5c5174aa9c3", "0x25565f4a29a2c0700f27b668342d9250da13030e", "0x89d99c423141b679e56b3f51d2ddb5f433f47c17"]
  says: "of its seven owners"
  for: [notes, action]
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
  note: "tools/verify_card.py, claude-sonnet-5-5: Every claim holds: releaseOrMint mints (pool .sol:36) for router-listed off-ramp 0x26d3681d, which ecrecovers F+1 commit signers (MultiOCR3Base.sol:288,318); no other path or twin found."
  claims: "fc56bec6f7372881ee586c5700e81bd6e14df6391900519acbaee59a41a4438a"
- who: "misilva73:be0f9cfd-4db2-4f1f-9a15-9b1349508c67, Claude"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Pool mints (.sol:36) for router-listed off-ramp 0x26d3681d; registry names it USDM's pool, lane has RMN off, so F+1 ecrecover commit signers (MultiOCR3Base.sol:288,318) suffice."
  claims: "6da160e0615da4d64bbc99d60a50e4dce7a6a9b54837786b59919ce4071dddbb"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: USDM admin Safe 0x313d5b7e is 4 of 7 (admin-need, admin-owners ok); give-right, take-right pass, a stranger reverts; remote token owners named a gap; nothing else changed."
  claims: "01b8d5a788c6b1df63948bec522603341bfeb50d5a3460341a459713142639ce"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
- rmnremote-e8464c35-rotate-signer-before-migrating
---

## What happens

This pool mints USDM when an off-ramp the CCIP router lists for a source chain delivers a message. The off-ramp accepts commit reports on ECDSA signatures of its signers, so a quantum attacker who derives enough of them can mint USDM to any receiver.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x4109f7e577596432458f8d4dc2e78637428d5614#code) validates the caller and mints the message's amount to its receiver.
- The router lists [off-ramp 0x26d3681d](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) for one of this pool's source chains.
- That off-ramp [recovers each commit signature with ecrecover](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) to a configured signer.

## Reviewer notes

### Mechanism

releaseOrMint(releaseOrMintIn) runs _validateReleaseOrMint: the source chain must be supported, the RMN proxy 0x411de17f must not curse the lane, and the caller must be an off-ramp the router lists (_onlyOffRamp, router.isOffRamp); it then consumes the inbound rate limit and calls USDM.mint(receiver, amount) with the MINTER_ROLE it holds on USDM. The off-ramp executes messages from commit roots its OCR signers signed; MultiOCR3Base recovers each signature with ecrecover and needs F+1 distinct signers. The router lists the OffRamp 2.0 at 0x408428bc for the same source chain, which verifies messages through its CCV; either off-ramp's delivery runs the same mint. The pool's owner 0x44835bbb sets its router (setRouter, line 133) and rate limits.

Who can fix it: USDM's admin, the Safe 0x313d5b7e (four of seven signatures; admin-need, admin-owners). It can move the mint right to a bridge with its own post-quantum check, by giving it to the new contract (give-right) and then taking it from this pool (take-right). Taking the right away alone is no fix: it strands the tokens on the other chains. Their sides, on the six other chains, can follow: CCIP's own accounts own the pools there (other-chains). Who controls the token itself on those chains was not read. The pool's owner, CCIP's timelock 0x44835bbb, is a second party that can act. So MEDIUM holds.

### Checks

- eth_getCode at block 26,615,000: 15,283 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,615,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify/Blockscout/Routescan for 0x4109f7e577596432458f8d4dc2e78637428d5614: verified, name BurnWithFromMintRebasingTokenPool
- value at block 26,615,000: 0.00 ETH + 0 priced tokens = $0
- The related RMN card (0xe8464c35) is RMNRemote 1.6.0; the proxy this pool reads answers 0x0b047953 (RMN 2.1.0), which has no card of its own.
- The other source chains' off-ramps were not read.

- Second reading (#2690): the source chain is supported and not cursed, USDM is not paused, and the inbound rate limiter is on (capacity 1,000,000 USDM, 11.6 USDM a second), set by the pool's owner; it bounds a forged mint per window, it does not stop one. MEDIUM holds, as for the other CCIP pool cards.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26615000.
- 2026-12-14: confirmed by a second reader (#2690); supported chain, curse, USDM pause and rate limiter added as checks; MEDIUM kept.
- 2027-01-02: #7479: the card names the token's own admin and the move of the mint right as the fix. MEDIUM stays (the census).
- 2027-01-02: checks say what the account is that can make the move (#7479).
