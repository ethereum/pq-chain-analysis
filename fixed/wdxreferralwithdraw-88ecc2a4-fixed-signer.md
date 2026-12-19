---
id: wdxreferralwithdraw-88ecc2a4-fixed-signer
format: 2
title: Dormant referral payout trusts a fixed signer key that would stop at real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer's account takes real code; payouts are dormant today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88ecc2a47b10ae79307e08bc06bbae7f0429906f'
  name: WdxReferralWithdraw
  code: verified
  code_url: https://etherscan.io/address/0x88ecc2a47b10ae79307e08bc06bbae7f0429906f#code
  copies: 2
  family: 918aec5e55bef1c71624d9fd54ff31b8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: ecdsa
  source: '0x88ecc2a47b10ae79307e08bc06bbae7f0429906f'
  file: WdxReferralWithdraw.sol
  line: 20
  has: require(ecrecover(prefixedHash, v, r, s) == 0x3f3140632657b79FB3716e9852F6697bda9db677
  says: each payout requires a signature recovered to a constant signer key
  for:
  - evidence-1
  - justification
  - what
- id: token
  call: '0x88ecc2a47b10ae79307e08bc06bbae7f0429906f'
  fn: tokenContract()(address)
  is: '0x92c8E7473e845A779d54c09A6841114d2532E8ec'
  says: the token the contract pays out is 0x92c8…e8ec
  for:
  - what
- id: token-empty
  code: '0x92c8e7473e845a779d54c09a6841114d2532e8ec'
  is: empty
  says: the token address has no code at the block
  for:
  - justification
  - what
- id: transfer
  source: '0x88ecc2a47b10ae79307e08bc06bbae7f0429906f'
  file: WdxReferralWithdraw.sol
  line: 24
  has: tokenContract.transfer(address(msg.sender), numberOfTokens);
  says: each payout is a high-level call to the token, which reverts when the target has no code
  for:
  - what
- id: signer-eoa
  code: '0x3f3140632657b79fb3716e9852f6697bda9db677'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-88ecc2a4-2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WdxReferralWithdraw (verified): get_wdx pays only when the recovered address equals a signer
    constant in the code (0x3f31...b677, its deployer, a live key). Every payout reverts today: the token it pays
    (0x92c8e747) has no code on this chain; that address has nonce 0, so it is presumed a live key and code could
    appear there, which keeps the path dormant, not closed. Re-rated from MEDIUM to INFORMATIONAL PQ-17 as a dormant
    notice; holds no ETH. The author''s first draft removed it; the first refuter was unsure for that reason, the
    draft was rewritten, and a second refuter agreed with the card.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: get_wdx requires ecrecover == constant signer (WdxReferralWithdraw.sol:20); no setter or other payout path; token has no code at block; signer has no code"
  claims: "2e961286dee73abc5423a0a115fb0ebc21e0cb70086061dc09cff2e3bb10adc0"
related: []
---

## What happens

It pays token rewards to a caller who shows a signature from one signer key fixed in its code. Every payout reverts today because the token it pays has no code on this chain. If code appears there, payouts stop once the signer's account takes real code; an EIP-7702 delegation keeps working.

## Evidence

- [get_wdx](https://etherscan.io/address/0x88ecc2a47b10ae79307e08bc06bbae7f0429906f#code) requires the recovered address to equal a constant signer key.

## Reviewer notes

### Mechanism

get_wdx (lines 16-25) recovers the signer of a prefixed hash of msg.sender with ecrecover and requires it to equal the constant 0x3f3140632657b79FB3716e9852F6697bda9db677 (line 20), then calls transfer on tokenContract (line 24). tokenContract is set only in the constructor (lines 11-14) and holds 0x92c8e747..., which has no code at the block, so the high-level call reverts under Solidity 0.5. The signer key has no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a setter for the signer or the token: the contract has none and is not a proxy.
- Ruled out: an ERC-1271 path for a signer with code: get_wdx has none (line 20).
- Ruled out: a fixed gas for the recovery: the Solidity ecrecover builtin forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
