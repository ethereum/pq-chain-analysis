---
id: stockwavefactory-af0cbe3a-rotate-signer-before-migrating
format: 2
title: Stockwave launches stop if the quote signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can set a new signer with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf0cbe3a48258e1f3b736c71cb8aae118eef0c47'
  name: StockwaveFactory
  code: verified
  code_url: https://etherscan.io/address/0xaf0cbe3a48258e1f3b736c71cb8aae118eef0c47#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e67d54e0d2b7ad010d091b288484a647532a14c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Set a new signer key with setSigner before the account 0x4e67...a14c moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xaf0cbe3a48258e1f3b736c71cb8aae118eef0c47'
  file: src/StockwaveFactory.sol
  line: 512
  has: if (ECDSA.recover(quoteDigest(lh, startTick), signerSig) != signer) revert BadSignature();
  says: the quote signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: launch
  source: '0xaf0cbe3a48258e1f3b736c71cb8aae118eef0c47'
  file: src/StockwaveFactory.sol
  lines:
  - 456
  - 465
  has: _verify(lh, p.creator, creatorSig, startTick, signerSig);
  says: launch verifies both signatures before deploying the token
  for:
  - what
- id: setsigner
  source: '0xaf0cbe3a48258e1f3b736c71cb8aae118eef0c47'
  file: src/StockwaveFactory.sol
  lines:
  - 277
  - 281
  has: function setSigner(address s) external onlyOwner {
  says: the owner replaces the signer with setSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xaf0cbe3a48258e1f3b736c71cb8aae118eef0c47'
  fn: owner()(address)
  is: '0x4e67d54e0d2b7ad010d091b288484a647532a14c'
  says: the owner is the account 0x4e67...a14c
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xaf0cbe3a48258e1f3b736c71cb8aae118eef0c47'
  fn: signer()(address)
  is: '0x4e67d54e0d2b7ad010d091b288484a647532a14c'
  says: the stored signer is the account 0x4e67...a14c
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x4e67d54e0d2b7ad010d091b288484a647532a14c'
  is: empty
  says: the signer's account has no code
  for:
  - action
  - evidence-2
- id: deposit
  source: '0xaf0cbe3a48258e1f3b736c71cb8aae118eef0c47'
  file: src/StockwaveFactory.sol
  line: 396
  has: function deposit(bytes32 lh, uint64 deadline, bytes32 pairId, uint256 devBuy) external payable nonReentrant
    {
  says: creators pay the launch fee into escrow here
  for:
  - whose
- id: cancel
  source: '0xaf0cbe3a48258e1f3b736c71cb8aae118eef0c47'
  file: src/StockwaveFactory.sol
  lines:
  - 421
  - 428
  has: if (msg.sender != e.creator) revert NotCreator();
  says: a creator cancels a pending deposit by a direct call
  for:
  - what
  - whose
- id: reclaim
  source: '0xaf0cbe3a48258e1f3b736c71cb8aae118eef0c47'
  file: src/StockwaveFactory.sol
  lines:
  - 442
  - 450
  has: if (block.timestamp <= e.deadline) revert TooEarly();
  says: a creator reclaims a stalled deposit after its deadline by a direct call
  for:
  - what
  - whose
- id: tx
  tx: '0x42958649d06f935dc3cb2974557425b76121a6ed4487a6a72d971be1a4202f1b'
  to: '0xaf0cbe3a48258e1f3b736c71cb8aae118eef0c47'
  ok: true
  says: a launch (selector 0x0f47d6cf) succeeded at block 26,252,045
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-af0cbe3a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StockWave factory: launches need one stored quote signer''s ECDSA signature (line 512); the owner,
    the same live account, can setSigner; creators keep cancel and reclaim, and their own signature goes through
    ERC-1271 when they have code. PQ-17 notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify compares the recovered quote signer with the stored signer (507-513); setSigner is owner-only; signer has no code"
  claims: "931033f0cfe30156e2a20ee4d50fc07107adf8af69b821b46a7839f81c2f8438"
related: []
---

## What happens

This factory launches tokens only when the ECDSA signature on the launch quote recovers to the stored signer. If that signer's account takes real code, launches stop until the owner sets a new signer; an EIP-7702 delegation keeps working. Creators can still cancel or reclaim their deposits.

## Evidence

- [_verify](https://etherscan.io/address/0xaf0cbe3a48258e1f3b736c71cb8aae118eef0c47#code) compares the ECDSA-recovered quote signer with the stored signer; setSigner (owner only) replaces it.
- A [launch](https://etherscan.io/tx/0x42958649d06f935dc3cb2974557425b76121a6ed4487a6a72d971be1a4202f1b) succeeded at block 26,252,045 with the stored signer, an account without code.

## Reviewer notes

### Mechanism

launch (StockwaveFactory.sol 456-465) is relayer-only and calls _verify (507-513): the creator's signature goes through OpenZeppelin SignatureChecker (ERC-1271 when the creator has code), then ECDSA.recover of the EIP-712 quote digest must equal the stored signer, else BadSignature. Under EIP-8151 a signer whose account has real code recovers nothing, so every launch reverts. setSigner (277-281) is onlyOwner and sets any non-zero address; it needs no signature, so the owner can call it directly even after its own account takes code. At block 26,438,999 owner, signer, relayer and treasury are all the same account 0x4e67d54e...a14c, which has no code and nonce 47; pendingOwner is zero; the contract is not paused, has launched 10 tokens and holds no ETH. Deposits stay refundable: cancel (421-428) while pending and reclaim (442-450) after the deadline, both called directly by the creator.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the creator signature as a second affected path: SignatureChecker v5.0 asks a creator with code through ERC-1271 (lines 23-29), so creators whose accounts take real code are not locked out by the recovery.
- Ruled out: funds locked by a migrating signer: cancel and reclaim need only the creator's own call, and _send uses call with all gas.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas to the precompile; the scan found no gas constant.
- Ruled out: other recoveries in the deployed hook and token code: no recover or ecrecover in StockwaveHook, StockwaveToken or StockwaveTokenDeployer sources.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
