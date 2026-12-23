---
id: verb-de28a6ec-rotate-signer-before-migrating
format: 2
title: 'Verb: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is shut at the block (public sale not started). The owner can open it; then a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde28a6ec224bc234b56b10c09e14e62c2ee3df71'
  name: Verb
  code: verified
  code_url: https://etherscan.io/address/0xde28a6ec224bc234b56b10c09e14e62c2ee3df71#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95d9f3484284b06a6d844bb3900d2901e88e4727'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xde28a6ec224bc234b56b10c09e14e62c2ee3df71'
  file: contracts/Verb.sol
  line: 233
  has: return ECDSA.recover(digest, sig) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xde28a6ec224bc234b56b10c09e14e62c2ee3df71'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xde28a6ec224bc234b56b10c09e14e62c2ee3df71'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xde28a6ec224bc234b56b10c09e14e62c2ee3df71'
  file: contracts/Verb.sol
  line: 224
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sale-condition
  source: '0xde28a6ec224bc234b56b10c09e14e62c2ee3df71'
  file: contracts/Verb.sol
  line: 90
  has: require(isPublicSaleActive(), "PUBLIC_MINT_IS_NOT_YET_ACTIVE");
  says: mint (isSecured(1)) reverts unless the public sale is active
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-rule
  source: '0xde28a6ec224bc234b56b10c09e14e62c2ee3df71'
  file: contracts/Verb.sol
  line: 262
  has: return block.timestamp >= publicSaleStartTime;
  says: the public sale is active only once the block time reaches publicSaleStartTime
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-start-now
  call: '0xde28a6ec224bc234b56b10c09e14e62c2ee3df71'
  fn: publicSaleStartTime()(uint256)
  is: 95787115231
  says: the public sale starts at time 95,787,115,231, far after the block's time 1,794,969,479
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-setter
  source: '0xde28a6ec224bc234b56b10c09e14e62c2ee3df71'
  file: contracts/Verb.sol
  lines:
  - 236
  - 241
  has: function setTimestamps( uint256 _dutchAuctionStartTime, uint256 _presaleStartTime, uint256 _publicSaleStartTime, uint256 _refundEndTime ) external onlyOwner {
  says: only the owner can call setTimestamps
  for:
  - what
  - action
  - evidence-2
  - notes
- id: sale-setter-write
  source: '0xde28a6ec224bc234b56b10c09e14e62c2ee3df71'
  file: contracts/Verb.sol
  line: 257
  has: publicSaleStartTime = _publicSaleStartTime;
  says: setTimestamps writes publicSaleStartTime, so the owner can move the start into the past
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xde28a6ec224bc234b56b10c09e14e62c2ee3df71'
  fn: owner()(address)
  is: '0x95d9f3484284b06a6d844bb3900d2901e88e4727'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x95d9f3484284b06a6d844bb3900d2901e88e4727'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x95d9f3484284b06a6d844bb3900d2901e88e4727'
  min: 1
  says: the owner's account has sent transactions, so it can open the sale
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (Verb.sol:104-112) needs isPublicSaleActive and recovers ECDSA against the stored signer (233); setSigner/setTimestamps are onlyOwner (224, 236-257); owner live, start 95787115231"
  claims: "af0e65b5aa4fea2b9848d01d9d3a62babc9d97b28132c77b2eb03eb888ba9687"
related: []
---

## What happens

Verb checks the stored signer's ECDSA signature for mints, but mint is shut at the block: the public sale's start is set far in the future. The owner can move it with setTimestamps; then a signer that takes real code breaks mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xde28a6ec224bc234b56b10c09e14e62c2ee3df71#code) requires the public sale to have started, then recovers the signature with ECDSA against the stored signer.
- [setTimestamps and setSigner](https://etherscan.io/address/0xde28a6ec224bc234b56b10c09e14e62c2ee3df71#code) move the sale's start time and replace the signer; only the owner can call them.
- The public sale starts at time 95,787,115,231, after the block; the owner is [0x95d9…4727](https://etherscan.io/address/0x95d9f3484284b06a6d844bb3900d2901e88e4727), an account without code.

## Reviewer notes

### Mechanism

isAuthorized (contracts/Verb.sol, line 228) recovers a signer on line 233 and tests it on line 233 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Verb.sol, line 224) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint requires isPublicSaleActive() (line 90), which needs block.timestamp >= publicSaleStartTime (line 262); publicSaleStartTime() is 95,787,115,231 and the block's time is 1,794,969,479. The owner, an account without code that has sent transactions, can set it with setTimestamps (line 236, write on line 257); the path is not closed for good. Supply is 680 of the fixed 7,500. No signature recovery by this address is on record; 5 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#518) states the public sale's future start time and the owner's way to move it with setTimestamps; migration notice and rating stand.
