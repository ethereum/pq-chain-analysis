---
id: referralfactory-0db357ed-entry-by-own-signature-only
format: 2
title: Users whose accounts take real code can no longer register a referral
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves its account to real code first; nothing the user holds is at stake.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0db357ed191a5191791f68a1ee45bd9f4ef20196'
  name: ReferralFactory
  code: verified
  code_url: https://etherscan.io/address/0x0db357ed191a5191791f68a1ee45bd9f4ef20196#code
  copies: 1
  upgradeable: 'no'
  admin: '0x28a24e5c432d5b828259ef2b1cc1bcd326996252'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users to register their referral before moving their account to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: recover
  source: '0x0db357ed191a5191791f68a1ee45bd9f4ef20196'
  file: contracts/ReferralFactory.sol
  line: 306
  has: address signer = ECDSA.recover(hash, signature);
  says: the registration signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: match
  source: '0x0db357ed191a5191791f68a1ee45bd9f4ef20196'
  file: contracts/ReferralFactory.sol
  line: 308
  has: if (signer != user) revert InvalidSignature();
  says: the recovered address must be the user being registered
  for:
  - action
  - evidence-1
  - justification
  - what
- id: record
  source: '0x0db357ed191a5191791f68a1ee45bd9f4ef20196'
  file: contracts/ReferralFactory.sol
  line: 310
  has: referrals[user] = referrer;
  says: only after the check is the user's referrer recorded
  for:
  - justification
  - what
- id: open
  source: '0x0db357ed191a5191791f68a1ee45bd9f4ef20196'
  file: contracts/ReferralFactory.sol
  lines:
  - 109
  - 116
  has: ) external {
  says: 'registerReferral has no caller check: anyone may submit a user''s signed registration'
  for:
  - what
- id: batch
  source: '0x0db357ed191a5191791f68a1ee45bd9f4ef20196'
  file: contracts/ReferralFactory.sol
  lines:
  - 152
  - 154
  has: if (signer != user) revert BatchInvalidSignature(i, user, signer);
  says: the batch path recovers each signature and requires it to be the user's own
  for:
  - evidence-2
  - what
- id: campaigns
  call: '0x0db357ed191a5191791f68a1ee45bd9f4ef20196'
  fn: getCampaigns(uint256,uint256)(address[])
  args:
  - 0
  - 10
  is:
  - '0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f'
  - '0x12a85685d21bda78796efa05486120a756a2bc22'
  says: the factory has deployed two campaigns, at their own addresses
  for:
  - notes
- id: operator
  source: '0x0db357ed191a5191791f68a1ee45bd9f4ef20196'
  file: contracts/ReferralCampaign.sol
  line: 111
  has: if (signer != operator) {
  says: the operator check the row named is in the campaign code, which runs at the campaigns' addresses
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0db357ed, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from fixed-signer to entry-by-own-signature-only: this address is the ReferralFactory, which
    records a referral only when the user''s own signature recovers (no ERC-1271, no direct call); anyone may submit,
    so the user can send it itself and its wallet vouches: covered (the lead''s ruling of 2026-12-21 covers a signer
    that can send the checking transaction). PQ-21, INFORMATIONAL. The operator check the row described runs in
    the two campaigns it deployed, listed on the task. Refuter agreed; the card check''s objection (an unchecked
    ''holds nothing'' sentence) was corrected by dropping it.'
- who: "reader-190"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registration needs the user's own ECDSA signature (lines 306-308, batch 152-154) and nothing else writes referrals; no caller check, so the user sends and vouches: covered"
  claims: "cbf3ad9e3cfbe9b1411c506ac553c134a6907f516289fa95d8201a7e60830c14"
related: []
---

## What happens

This factory records a user's referrer only when the user's own ECDSA signature names the referral code; anyone may submit it. A user whose account takes real code can no longer register; an EIP-7702 delegation keeps working.

## Evidence

- [_registerReferralInternal](https://etherscan.io/address/0x0db357ed191a5191791f68a1ee45bd9f4ef20196#code) recovers the signature with ECDSA and reverts unless it is the user's own.
- [registerReferralBatch](https://etherscan.io/address/0x0db357ed191a5191791f68a1ee45bd9f4ef20196#code) makes the same check for each user in a batch.

## Reviewer notes

### Mechanism

registerReferral (lines 109-116, no caller check) and registerReferralBatch (lines 126-161) take a user, a referral code hash and a 65-byte signature. Each builds the EIP-712 hash of RegisterReferral(user, codeHash), recovers it with OpenZeppelin ECDSA.recover (line 306, batch line 152) and reverts unless the recovered address equals the user (line 308, batch line 154). Only then does it write referrals[user] = referrer (lines 310 and 156). Under EIP-8151 a user whose account has real code recovers nothing, so OpenZeppelin's recover reverts and the user cannot be registered. No other function writes referrals: registerReferralCode only registers a referrer's own codes by msg.sender, createCampaign deploys campaigns. Under the amended text, a user's wallet that vouches in the same transaction (the user may submit the registration itself, since no caller check exists) can register again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: none; the verified source has no isValidSignature call.
- Ruled out: a direct call that registers the caller as referee: none; referrals is written only at lines 156 and 310, both after the signature check.
- Ruled out: the row's claim (an immutable operator key in ReferralCampaign.claim, line 111) is about the campaigns this factory deploys, not about this address: the factory lists two campaigns at the block, 0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f and 0x12a85685d21bda78796efa05486120a756a2bc22, each its own address with its own code and holdings; each needs its own row under fixed-signer.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, which calls the precompile with all remaining gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
