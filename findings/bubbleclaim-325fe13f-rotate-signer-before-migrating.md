---
id: bubbleclaim-325fe13f-rotate-signer-before-migrating
format: 2
title: Bubble claim contract trusts one signer key the owner can replace
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x325fe13f91022e140c98529327272f0b43ba834b'
  name: BubbleClaim
  code: verified
  code_url: https://etherscan.io/address/0xfc84552c954a0a20412906a865934876d15bcdcb#code
  proxy_of: '0xfc84552c954a0a20412906a865934876d15bcdcb'
  copies: 2
  family: 6423f88a3ccca45783bec951739f0718
  upgradeable: 'yes'
  admin: '0xe4dbe13ef1f5aac1e65383ec171947f4c024a0cc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerWallet before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfc84552c954a0a20412906a865934876d15bcdcb'
  file: contracts/BubbleClaim.sol
  line: 522
  has: address signer = ECDSA.recover(hash, _v, _r, _s);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xfc84552c954a0a20412906a865934876d15bcdcb'
  file: contracts/BubbleClaim.sol
  line: 523
  has: return signer == signerWallet;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfc84552c954a0a20412906a865934876d15bcdcb'
  file: contracts/BubbleClaim.sol
  lines:
  - 428
  - 431
  has: function setSignerWallet(address _signerWallet) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
- id: authorize
  source: '0xfc84552c954a0a20412906a865934876d15bcdcb'
  file: contracts/BubbleClaim.sol
  line: 169
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the code
  for:
  - evidence-2
  - what
- id: period
  source: '0xfc84552c954a0a20412906a865934876d15bcdcb'
  file: contracts/BubbleClaim.sol
  lines:
  - 418
  - 419
  has: revert ClaimHasStarted();
  says: the claim start date cannot be moved once claims have started
  for:
  - what
- id: owner
  call: '0x325fe13f91022e140c98529327272f0b43ba834b'
  fn: owner()(address)
  is: '0xe4dbe13ef1f5aac1e65383ec171947f4c024a0cc'
  says: the owner that can replace the signer and upgrade
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xe4dbe13ef1f5aac1e65383ec171947f4c024a0cc'
  is: 8
  says: the owner has sent transactions
  for:
  - notes
- id: ownercode
  code: '0xe4dbe13ef1f5aac1e65383ec171947f4c024a0cc'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: signer
  storage: '0x325fe13f91022e140c98529327272f0b43ba834b'
  slot: 0
  is: '0x611185d33ebd22bc6cec6fe850d31e6833512037'
  says: the stored signer key
  for:
  - notes
- id: signercode
  code: '0x611185d33ebd22bc6cec6fe850d31e6833512037'
  is: empty
  says: the signer account has no code today
  for:
  - notes
- id: start
  call: '0x325fe13f91022e140c98529327272f0b43ba834b'
  fn: claimStartDate()(uint256)
  is: 1715767200
  says: holder claims started at 1,715,767,200
  for:
  - notes
- id: paused
  call: '0x325fe13f91022e140c98529327272f0b43ba834b'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: claimtry
  call: '0x325fe13f91022e140c98529327272f0b43ba834b'
  data: '0x302f7cd700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x74cfa44a'
  says: a holder claim reverts with ClaimPeriodExceeded
  for:
  - evidence-2
  - what
- id: farmertry
  call: '0x325fe13f91022e140c98529327272f0b43ba834b'
  data: '0xe86e7b440000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x74cfa44a'
  says: a farmer claim reverts with ClaimPeriodExceeded
  for:
  - evidence-2
  - what
- id: symbol
  call: '0xe9689028ede16c2fdfe3d11855d28f8e3fc452a3'
  fn: symbol()(string)
  is: BUBBLE
  says: the token the contract pays out is BUBBLE
  for:
  - what
- id: token
  call: '0x325fe13f91022e140c98529327272f0b43ba834b'
  fn: bubble()(address)
  is: '0xe9689028ede16c2fdfe3d11855d28f8e3fc452a3'
  says: the token the contract pays out
  for:
  - notes
- id: bal
  call: '0xe9689028ede16c2fdfe3d11855d28f8e3fc452a3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x325fe13f91022e140c98529327272f0b43ba834b'
  is: 0
  says: the proxy holds no BUBBLE
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-325fe13f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: BubbleClaim claims check one stored signer; owner can setSignerWallet.
    Dormant (claim windows ended). LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "3138a712955170878624cfc1ef5b2c7ed85fb9e684e41968a8dbcad8cdeef840"
related: []
---

## What happens

Claims of vested BUBBLE pay out only with an ECDSA signature from one stored signer key. It is dormant: both claim windows have ended and it holds no BUBBLE. If the owner reopens it by upgrade, a signer account with real code fails every claim; an EIP-7702 delegation keeps working.

## Evidence

- The [verified code](https://etherscan.io/address/0xfc84552c954a0a20412906a865934876d15bcdcb#code) recovers each claim signature with ECDSA and compares it with the stored signer, which setSignerWallet replaces.
- A claim at this [proxy](https://etherscan.io/address/0x325fe13f91022e140c98529327272f0b43ba834b) reverts with ClaimPeriodExceeded; its [owner](https://etherscan.io/address/0xe4dbe13ef1f5aac1e65383ec171947f4c024a0cc) can upgrade it.

## Reviewer notes

### Mechanism

claim and farmerClaim (lines 199-313) are whenNotPaused, check the claim window and a one-hour signature validity, then call _matchAddressSigner, which hashes the claim with EIP-712 and the caller's nonce, recovers the signer with ECDSA.recover (line 522) and requires it to equal the stored signerWallet (line 523); the claim then transfers BUBBLE to the caller. setSignerWallet (lines 428-431, onlyOwner) replaces the signer. At block 26,438,999 the contract is not paused, claimStartDate is 1,715,767,200 so the holder window (730 + 90 days) ended at 1,786,615,200, and the farmer window ended at 1,742,292,000; a call to either claim reverts with ClaimPeriodExceeded before the recovery. setClaimStartDate refuses a new start once a claim has started (lines 418-419), so only an upgrade (UUPS, _authorizeUpgrade onlyOwner, line 169) can reopen claims. The owner is an account with no code and nonce 8; the stored signer 0x6111...2037 has no code and nonce 0. The proxy holds 0 BUBBLE; withdrawAllToken lets the owner sweep BUBBLE to the treasury without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _matchAddressSigner has none (lines 521-523).
- Ruled out: path closed for good: both claim windows ended and setClaimStartDate cannot restart them, but the live owner can upgrade the code, so the card keeps the finding and states the dormancy.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, which forwards all gas to the precompile.
- Ruled out: a signature checked later by another party: each signature is used once by the caller at claim time, with a nonce and a one-hour validity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
