---
id: mangrovestrategytradingv2-a7eb057c-rotate-signer-before-migrating
format: 2
title: New strategies stop registering if the admin signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the admin signer moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7eb057cec835d8c20e01199d6f429a59fa19db9'
  name: MangroveStrategyTradingV2
  code: verified
  code_url: https://etherscan.io/address/0xa7eb057cec835d8c20e01199d6f429a59fa19db9#code
  copies: 3
  family: 153287ba7882d860535e77824339e805
  upgradeable: 'no'
  admin: '0x1a2fd1594a0d94f999b384c174853631d8d11d26'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the admin signer with setAdminSigner before moving the owner's account, which is also the signer,
  to real code.
evidence_level: source
checks:
- id: firstdep
  source: '0xa7eb057cec835d8c20e01199d6f429a59fa19db9'
  file: contracts/MangroveStrategyTradingV2.sol
  line: 278
  has: if (!activeStrategies[user][strategyId]) {
  says: the signature is checked when a user opens a new strategy
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa7eb057cec835d8c20e01199d6f429a59fa19db9'
  file: contracts/MangroveStrategyTradingV2.sol
  lines:
  - 284
  - 285
  has: if (recovered != adminSigner) revert InvalidSignature();
  says: the signature is recovered with ECDSA and must equal the stored adminSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa7eb057cec835d8c20e01199d6f429a59fa19db9'
  file: contracts/MangroveStrategyTradingV2.sol
  lines:
  - 569
  - 572
  has: function setAdminSigner(address newAdminSigner) external onlyOwner {
  says: the owner replaces adminSigner by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balances
  source: '0xa7eb057cec835d8c20e01199d6f429a59fa19db9'
  file: contracts/MangroveStrategyTradingV2.sol
  line: 295
  has: balances[user][strategyId][token] += amount;
  says: deposits are credited to each user's own balance
  for:
  - whose
- id: owner
  call: '0xa7eb057cec835d8c20e01199d6f429a59fa19db9'
  fn: owner()(address)
  is: '0x1a2fd1594a0d94f999b384c174853631d8d11d26'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminsigner
  call: '0xa7eb057cec835d8c20e01199d6f429a59fa19db9'
  fn: adminSigner()(address)
  is: '0x1a2fd1594a0d94f999b384c174853631d8d11d26'
  says: the admin signer at the block is the owner's account
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x1a2fd1594a0d94f999b384c174853631d8d11d26'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - evidence-2
- id: paused
  call: '0xa7eb057cec835d8c20e01199d6f429a59fa19db9'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a7eb057c, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: the admin signer gates deposit, and the owner can replace it by a direct call'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a new strategy needs the admin signer's ECDSA signature; the live owner, itself the signer, replaces it by a direct call: PQ-17, INFORMATIONAL."
  claims: "7e8d4b22a6ec2d00c39dda2ac8f7b13e38c42765ee31dab230c30f61d956a125"
related: []
---

## What happens

This trading vault opens a user's new strategy only on a deposit carrying the admin signer's ECDSA signature. If that signer's account takes real code, new strategies are refused; an EIP-7702 delegation keeps working. The owner can name a new signer.

## Evidence

- [deposit](https://etherscan.io/address/0xa7eb057cec835d8c20e01199d6f429a59fa19db9#code) registers a new strategy only if the recovered signer equals adminSigner.
- [setAdminSigner](https://etherscan.io/address/0xa7eb057cec835d8c20e01199d6f429a59fa19db9#code) lets the owner replace that key; owner and signer are the same account.

## Reviewer notes

### Mechanism

deposit (lines 266-298) checks a signature only when the caller has no active strategy under that id (line 278): it recovers an EIP-191 signature over (botAddress, chainid, this) with OpenZeppelin ECDSA and reverts unless the result equals the stored adminSigner (lines 284-285), then records the strategy's bot. Under EIP-8151 a recovery for an account with real code returns nothing, so once the adminSigner account takes real code no new strategy can be opened; existing strategies keep depositing without a signature. setAdminSigner (lines 569-574) is onlyOwner and replaces the key on a direct call. At the block owner() and adminSigner() are both 0x1a2fd159...1d26, an account with no code and nonce 45, so its holder can rotate the key before or after migrating. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for the admin signer: deposit has none (lines 284-285).
- Ruled out: funds locked by the admin key: withdraw (lines 304-323) needs no signature and works while paused; the admin key gates only registering a new strategy.
- Ruled out: per-strategy bot keys: openTrade and closeTrade (lines 363, 455) recover the bot's EIP-712 signature against strategyBots, which cannot be replaced (line 287); only whitelisted relayers submit them, and the owner's emergencyCloseTrade (line 528) unlocks an open trade's tokens. Who holds the bot keys is not shown on chain; the reader may want a separate row for them.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover through a staticcall with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
