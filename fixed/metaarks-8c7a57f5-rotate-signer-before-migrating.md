---
id: metaarks-8c7a57f5-rotate-signer-before-migrating
format: 2
title: 'MetaArks: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed presale minting is dormant after its window; the owner can reopen it and replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c7a57f5288a0dedd56f5e546e370726520a656c'
  name: MetaArks
  code: verified
  code_url: https://etherscan.io/address/0xf4d4ecd5941146b5bb8a64ff8b9854c9c20a29a1#code
  proxy_of: '0xf4d4ecd5941146b5bb8a64ff8b9854c9c20a29a1'
  copies: 2
  family: e06406eaf1c517ab21c69f138f7ed8ca
  upgradeable: 'yes'
  admin: '0x6d3b7fd0feb6efacd56e412ac58ccf48d31e4ed4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setCouponSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf4d4ecd5941146b5bb8a64ff8b9854c9c20a29a1'
  file: contracts/MetaArks.sol
  line: 160
  has: address _signer = ecrecover(_digest, _coupon.v, _coupon.r, _coupon.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf4d4ecd5941146b5bb8a64ff8b9854c9c20a29a1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf4d4ecd5941146b5bb8a64ff8b9854c9c20a29a1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf4d4ecd5941146b5bb8a64ff8b9854c9c20a29a1'
  file: contracts/MetaArks.sol
  line: 163
  has: return _signer == couponSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf4d4ecd5941146b5bb8a64ff8b9854c9c20a29a1'
  file: contracts/MetaArks.sol
  line: 368
  has: function setCouponSigner
  says: setCouponSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8c7a57f5288a0dedd56f5e546e370726520a656c'
  fn: couponSigner()(address)
  is: '0x6d3b7fd0feb6efacd56e412ac58ccf48d31e4ed4'
  says: The signer it keeps in storage is 0x6d3b7fd0feb6efacd56e412ac58ccf48d31e4ed4 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x6d3b7fd0feb6efacd56e412ac58ccf48d31e4ed4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-start
  call: '0x8c7a57f5288a0dedd56f5e546e370726520a656c'
  fn: preSaleStart()(uint32)
  is: 1664452800
  says: The presale starts at this timestamp.
  for: [what, justification, notes]
- id: window-duration
  call: '0x8c7a57f5288a0dedd56f5e546e370726520a656c'
  fn: preSaleDuration()(uint256)
  is: 7200
  says: The two-hour window ended before the pinned block.
  for: [what, justification, notes]
- id: window-guard
  source: '0xf4d4ecd5941146b5bb8a64ff8b9854c9c20a29a1'
  file: contracts/MetaArks.sol
  line: 187
  has: (_now <= preSaleStart + preSaleDuration)
  says: Presale minting requires the configured window.
  for: [what, justification, notes]
- id: reopening
  source: '0xf4d4ecd5941146b5bb8a64ff8b9854c9c20a29a1'
  file: contracts/MetaArks.sol
  lines: [364, 374]
  has: preSaleDuration = _duration;
  says: The owner can reset the presale start and duration.
  for: [what, justification, evidence-2, notes]
- id: live-owner
  call: '0x8c7a57f5288a0dedd56f5e546e370726520a656c'
  fn: owner()(address)
  is: '0x6d3b7fd0feb6efacd56e412ac58ccf48d31e4ed4'
  says: The owner is the checked account without code.
  for: [what, justification, evidence-2, notes]
- id: supply
  call: '0x8c7a57f5288a0dedd56f5e546e370726520a656c'
  fn: totalSupply()(uint256)
  is: 50
  says: Supply remains below the available sale allocation.
  for: [notes]
- id: available-supply
  call: '0x8c7a57f5288a0dedd56f5e546e370726520a656c'
  fn: getAvailableSupply()(uint256)
  is: 8999
  says: The reserved allocation leaves capacity for presale minting.
  for: [notes]
- id: presale-flag
  call: '0x8c7a57f5288a0dedd56f5e546e370726520a656c'
  fn: preSalePaused()(bool)
  is: false
  says: The presale is not separately paused.
  for: [notes]
- id: whitelist-flag
  call: '0x8c7a57f5288a0dedd56f5e546e370726520a656c'
  fn: onlyWhitelisted()(bool)
  is: true
  says: Non-owner presale callers need the signed coupon.
  for: [notes]
- id: batch-limit
  call: '0x8c7a57f5288a0dedd56f5e546e370726520a656c'
  fn: maxMintAmount()(uint256)
  is: 10
  says: A one-token mint is within the batch limit.
  for: [notes]
- id: wallet-limit
  call: '0x8c7a57f5288a0dedd56f5e546e370726520a656c'
  fn: nftPerAddressLimit()(uint256)
  is: 10
  says: A fresh caller has an available mint allowance.
  for: [notes]
- id: treasury
  call: '0x8c7a57f5288a0dedd56f5e546e370726520a656c'
  fn: safeTreasury()(address)
  is: '0xd5be6dfe6b89f8df0e851bf4976e114e5e604ede'
  says: Presale proceeds go to this treasury.
  for: [notes]
- id: treasury-code
  code: '0xd5be6dfe6b89f8df0e851bf4976e114e5e604ede'
  is: empty
  says: The treasury has no code that could reject the payment.
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned checks and MetaArks.sol show a dormant, owner-reopenable presale that requires the stored signer's ecrecover result and permits signer rotation before migration."
  claims: "d7cc2d1875302dfb752a7f402cb3f327ab7ad83f744223fdaff39b5e4d99749a"
related: []
---

## What happens

MetaArks' signed presale is dormant because its window ended. The owner can reopen it and replace its signer. If reopened after the signing account moves to real code, its signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- [_isVerifiedCoupon](https://etherscan.io/address/0xf4d4ecd5941146b5bb8a64ff8b9854c9c20a29a1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [Owner controls](https://etherscan.io/address/0xf4d4ecd5941146b5bb8a64ff8b9854c9c20a29a1#code) can reset the presale window and change its signer.
- The signer at the block is [0x6d3b…4ed4](https://etherscan.io/address/0x6d3b7fd0feb6efacd56e412ac58ccf48d31e4ed4), an account without code.

## Reviewer notes

### Mechanism

preSaleMint reaches _isVerifiedCoupon (contracts/MetaArks.sol:155–164), which recovers on line 160 and compares with couponSigner on line 163. setCouponSigner on line 368 changes it. No ERC-1271 branch exists. Under EIP-8151 recovery fails for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- preSaleStart 1664452800 plus duration 7200 is before the pinned timestamp 1794969479. preSalePaused is false and onlyWhitelisted is true. The live owner can reset both start and duration.
- Supply 50 is below available supply 8999. Batch and per-address limits are both 10. A fresh caller with a coupon and sufficient payment can mint after reopening; sequential IDs and the mint hook add no further gate. The treasury has no code and can accept payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading finds the presale dormant after its owner-adjustable window.
