---
id: timebidpositionmarket-4f6a215a-rotate-signer-before-migrating
format: 2
title: Timebid market purchases stop if the signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases stop if the signer key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f6a215a7c4241f55d6c3ed79fb66cae594ec8aa'
  name: TimebidPositionMarket
  code: verified
  code_url: https://etherscan.io/address/0x4f6a215a7c4241f55d6c3ed79fb66cae594ec8aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4d684328b21af4bbd6d469c7adb1659a3437051c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the owner call setAuthorizationSigner with a fresh key before the server key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x4f6a215a7c4241f55d6c3ed79fb66cae594ec8aa'
  file: contracts/TimebidPositionMarket.sol
  line: 107
  has: address recoveredSigner = ECDSA.recoverCalldata(intentDigest(intent), authorization);
  says: the signature over the purchase intent is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x4f6a215a7c4241f55d6c3ed79fb66cae594ec8aa'
  file: contracts/TimebidPositionMarket.sol
  line: 108
  has: if (recoveredSigner != authorizationSigner) revert InvalidAuthorization(recoveredSigner);
  says: the purchase reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4f6a215a7c4241f55d6c3ed79fb66cae594ec8aa'
  file: contracts/TimebidPositionMarket.sol
  lines:
  - 145
  - 148
  has: function setAuthorizationSigner(address newSigner) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerimm
  source: '0x4f6a215a7c4241f55d6c3ed79fb66cae594ec8aa'
  file: contracts/TimebidPositionMarket.sol
  line: 35
  has: address public immutable owner;
  says: the owner is fixed at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pay1
  source: '0x4f6a215a7c4241f55d6c3ed79fb66cae594ec8aa'
  file: contracts/TimebidPositionMarket.sol
  line: 114
  has: usdt.safeTransferFrom(intent.buyer, intent.seller, sellerAmount);
  says: the buyer's USDT goes to the seller
  for:
  - what
- id: pay2
  source: '0x4f6a215a7c4241f55d6c3ed79fb66cae594ec8aa'
  file: contracts/TimebidPositionMarket.sol
  line: 115
  has: usdt.safeTransferFrom(intent.buyer, intent.platformTreasury, platformAmount);
  says: the buyer's USDT also goes to the platform treasury
  for:
  - what
- id: owner
  call: '0x4f6a215a7c4241f55d6c3ed79fb66cae594ec8aa'
  fn: owner()(address)
  is: '0x4d684328b21af4bbd6d469c7adb1659a3437051c'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x4d684328b21af4bbd6d469c7adb1659a3437051c'
  is: empty
  says: the owner is an account without code, so it can send the call
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0x4f6a215a7c4241f55d6c3ed79fb66cae594ec8aa'
  fn: authorizationSigner()(address)
  is: '0xfb43120c5dfc5130fcb733c7047b0e2e4ba05ef4'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0xfb43120c5dfc5130fcb733c7047b0e2e4ba05ef4'
  is: empty
  says: the stored signer has no code at the block
  for:
  - what
- id: paused
  call: '0x4f6a215a7c4241f55d6c3ed79fb66cae594ec8aa'
  fn: paused()(bool)
  is: false
  says: the market is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4f6a215a, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Timebid market purchases stop if the signing key''s account takes real code. The market moves a buyer''s
    USDT only when a signature, recovered with ECDSA, matches the stored signer key. If that key''s account moves
    to real code, purchases revert; an EIP-7702 delegation keeps working. The owner can set a new key. Today the
    key is a plain account and the market is not paused. Have the owner call setAuthorizationSigner with a fresh
    key before the server key''s account takes real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry.
    Refuter agree. Reader (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

The market moves a buyer's USDT only when a signature, recovered with ECDSA, matches the stored signer key. If that key's account moves to real code, purchases revert; an EIP-7702 delegation keeps working. The owner can set a new key. Today the key is a plain account and the market is not paused.

## Evidence

- [executePurchase](https://etherscan.io/address/0x4f6a215a7c4241f55d6c3ed79fb66cae594ec8aa#code) recovers the signer with ECDSA and reverts unless it equals the stored key.
- [setAuthorizationSigner](https://etherscan.io/address/0x4f6a215a7c4241f55d6c3ed79fb66cae594ec8aa#code) lets the immutable owner, a plain account, replace the key.

## Reviewer notes

### Mechanism

executePurchase (lines 90-126) checks the caller is the buyer, the intent is fresh and unexpired, then recovers the signer with OpenZeppelin ECDSA.recoverCalldata over the EIP-712 intent digest (line 107) and reverts InvalidAuthorization unless it equals the stored authorizationSigner (line 108). Only then it pulls USDT from the buyer to the seller and the treasury (lines 114-115). There is no ERC-1271 branch and no purchase path without the signature. setAuthorizationSigner (lines 145-150) replaces the key and is callable only by the immutable owner (line 35), an account without code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: executePurchase has none (lines 107-108).
- Ruled out: a purchase without the signature: executePurchase is the only function that moves buyers' USDT (lines 90-126).
- Ruled out: an unset or dead owner or signer: the owner is immutable and nonzero, the signer is set, both without code at the block.
- Ruled out: a break with nobody migrating: ECDSA.recoverCalldata gives the precompile all gas, no fixed amount.
- Ruled out: use: the dossier lists two calls in the last 90 days, both from the owner (setting the signer and the treasury); no purchase is seen there.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
