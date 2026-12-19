---
id: marketng-7bc8b1b5-rotate-signer-before-migrating
format: 2
title: NFT marketplace trades stop if its market signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the market signer moves to real code; the owner can register another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f'
  name: MarketNG
  label: 'tofuNFT: Marketplace'
  code: verified
  code_url: https://etherscan.io/address/0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x079a889eb69013d451ecf45377258948116e2b3e'
value:
  usd: 713
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Register a new market signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: gate
  source: '0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f'
  file: contracts/MarketNG.sol
  line: 249
  has: require(marketSigners[detail.signer], 'unknown market signer');
  says: run accepts only a detail signed by a registered market signer
  for:
  - evidence-1
  - justification
  - what
- id: sigcheck
  source: '0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f'
  file: contracts/MarketNG.sol
  line: 253
  has: isSignatureValid(sigDetail, keccak256(abi.encode(detail)), detail.signer),
  says: run checks the detail's signature against the market signer for every opcode
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f'
  file: contracts/MarketNG.sol
  line: 804
  has: return ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), signature) == signer;
  says: the signature is checked by ECDSA recovery only
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f'
  file: contracts/MarketNG.sol
  lines:
  - 159
  - 166
  has: function updateSigner(address addr, bool remove) public onlyOwner {
  says: the owner adds or removes market signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f'
  file: contracts/MarketNG.sol
  line: 334
  has: function cancelBuys(uint256[] calldata ids) public nonReentrant whenNotPaused {
  says: cancelBuys is a direct call outside run
  for:
  - what
- id: cancel-who
  source: '0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f'
  file: contracts/MarketNG.sol
  line: 438
  has: require(inv.buyer == msg.sender || isExpired(id), 'caller is not buyer');
  says: the buyer cancels its own buy offer without a market signature
  for:
  - what
- id: owner
  call: '0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f'
  fn: owner()(address)
  is: '0x079a889eb69013d451ecf45377258948116e2b3e'
  says: the owner that can register market signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x079a889eb69013d451ecf45377258948116e2b3e'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x079a889eb69013d451ecf45377258948116e2b3e'
  min: 20
  says: the owner has sent transactions
  for:
  - notes
- id: msigner
  call: '0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f'
  fn: marketSigners(address)(bool)
  args:
  - '0x660c8251ca9ee617621ce4d3ca3c95e1a57ff67e'
  is: true
  says: 0x660c...f67e is a registered market signer
  for:
  - what
- id: signer-code
  code: '0x660c8251ca9ee617621ce4d3ca3c95e1a57ff67e'
  is: empty
  says: the market signer's account has no code
  for:
  - what
- id: signer-added
  logs: '0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f'
  topic: '0x90d56af4745c314d9b45054b55dc973378c558c1ad1554bccc70d39aa63a2cc5'
  from: 13636792
  to: 13636792
  has: 660c8251ca9ee617621ce4d3ca3c95e1a57ff67e
  says: the owner registered 0x660c...f67e as market signer in block 13,636,792
  for:
  - notes
- id: paused
  call: '0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f'
  fn: paused()(bool)
  is: false
  says: the market is not paused
  for:
  - what
- id: last-run
  tx: '0x01d046faf6515e067ce01d70b53516f62c2ead980b845f7d60cfd3a761e27951'
  to: '0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f'
  ok: true
  says: the latest run before the block, 2025-05-20, succeeded with a detail signed by 0x660c...f67e
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7bc8b1b5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: the market has had no call in the 90 days to the block and its last known run was 2025-05-20;
    a dormant contract a live owner could restart must be a notice that says so, and What happens (''the market
    is not paused'') presents it as a live market. The card should add that no trade has gone through since 2025-05-20.
    (the card was edited after this answer)'
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MarketNG (verified NFT market): each trade step through run needs an ECDSA signature from a market
    signer the owner registered (no ERC-1271), and the owner, a live account with no code, can register another
    with updateSigner. A signer that takes real code stops trades until then; buyers can still cancel their offers
    directly: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness. The refuter
    objected only that the card read as live; the latest known run is from 2025-05-20 and nothing called it in 90
    days. The reader agreed and added that, with the refuter''s check of that transaction. The 0.39 WETH held matches
    the stated value.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: run requires a registered signer (MarketNG.sol:249) checked by ECDSA.recover only (:804); owner, a live code-less account, rotates via updateSigner (:159); checks all ok"
  claims: "bb282d912cbbe2fda4f49036e7848b5ff029f4c45e65030a0402a4bf58a19a7b"
related: []
---

## What happens

Each trade through run needs an ECDSA signature from a market signer the owner registered. That signer has no code; the market is not paused, but its latest known trade was in May 2025. If it takes real code, run refuses trades until the owner adds another; buyers can still cancel offers directly.

## Evidence

- [run](https://etherscan.io/address/0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f#code) requires a registered market signer and checks its signature with ECDSA only.
- [updateSigner](https://etherscan.io/address/0x7bc8b1b5aba4df3be9f9a32dae501214dc0e4f3f#code) lets the owner, an account with no code, add or remove market signers.

## Reviewer notes

### Mechanism

run (MarketNG.sol 242-332) requires marketSigners[detail.signer] (line 249) and isSignatureValid(sigDetail, keccak256(abi.encode(detail)), detail.signer) (lines 252-255) for every opcode, before any sale, buy offer, bid or auction settlement. isSignatureValid (798-805) is ECDSA.recover over the personal_sign hash compared with the signer; no ERC-1271 path. updateSigner (159-166, onlyOwner) adds or removes signers. The signer 0x660c...f67e was added in tx 0xeba33457... (block 13,636,792; its EvMarketSignerUpdate log) and signed the details of the first (0x8c8519bf..., block 13,924,610) and latest (0x01d046fa..., block 22,525,457, 2025-05-20) run transactions, both successful. Owner 0x079a...2e3e is an account with no code and nonce 20. cancelBuys (334-338) lets a buyer, or anyone after expiry, cancel a buy offer and get the escrow back without the market signer; emergencyCancelAuction (345-357, onlyOwner) unwinds an open auction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: isSignatureValid is ECDSA.recover only (line 804).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA (ecrecover with all gas), and the dossier lists no replay.
- Ruled out: a paused or retired market: paused() is false at the block, and the signer is still registered; no call in the 90 days to the block, last run on 2025-05-20 (block 22,525,457).
- Ruled out: whose the 0.389 WETH and 0.0063 ETH held are: the contract escrows buy offers and auction bids, but the balance was not matched to open inventories, so whose is left empty.
- Ruled out: user signatures on the same contract (a seller's intention in run, a creator's request in swap) are compared with intent.user and req.creator; that is a separate notice for users, not this row's market-signer issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
