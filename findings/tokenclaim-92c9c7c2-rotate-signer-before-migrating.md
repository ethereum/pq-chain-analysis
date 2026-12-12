---
id: tokenclaim-92c9c7c2-rotate-signer-before-migrating
format: 2
title: Token claim stops if its signer account moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can replace the signer by a direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92c9c7c2c0d612e68ba39c5e886854ee3c9e00fd'
  name: TokenClaim
  code: verified
  code_url: https://etherscan.io/address/0x92c9c7c2c0d612e68ba39c5e886854ee3c9e00fd#code
  copies: 2
  family: ba7206939e4b4c2594d9aa27e6dc5bf5
  upgradeable: 'no'
  admin: '0x6bee425fc279d18bb6c988c27b748e9a18aacda9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before the admin account, which is also the signer, moves to real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x92c9c7c2c0d612e68ba39c5e886854ee3c9e00fd'
  file: main.sol
  line: 596
  has: return ecrecover(message, v, r, s);
  says: the signer is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: claimcmp
  source: '0x92c9c7c2c0d612e68ba39c5e886854ee3c9e00fd'
  file: main.sol
  line: 517
  has: require(recoverSigner(message, sig) == signer , 'wrong signature');
  says: claimTokens requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: refundcmp
  source: '0x92c9c7c2c0d612e68ba39c5e886854ee3c9e00fd'
  file: main.sol
  line: 559
  has: require(recoverSigner(message, sig) == signer , 'wrong signature');
  says: refund requires the recovered address to equal the stored signer
  for:
  - evidence-1
- id: setsigner
  source: '0x92c9c7c2c0d612e68ba39c5e886854ee3c9e00fd'
  file: main.sol
  lines:
  - 425
  - 429
  has: require(msg.sender == admin, 'only admin');
  says: setSigner lets the admin, by a direct call, replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x92c9c7c2c0d612e68ba39c5e886854ee3c9e00fd'
  fn: signer()(address)
  is: '0x6bee425fc279d18bb6c988c27b748e9a18aacda9'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
- id: admin
  call: '0x92c9c7c2c0d612e68ba39c5e886854ee3c9e00fd'
  fn: admin()(address)
  is: '0x6bee425fc279d18bb6c988c27b748e9a18aacda9'
  says: the admin at the block is the same account as the signer
  for:
  - action
  - evidence-2
- id: admincode
  code: '0x6bee425fc279d18bb6c988c27b748e9a18aacda9'
  is: empty
  says: the admin and signer account has no code at the block
  for:
  - action
- id: ido
  call: '0x92c9c7c2c0d612e68ba39c5e886854ee3c9e00fd'
  fn: idoToken()(address)
  is: '0xa16a609ff4e1a15b6ccb469e7a5dd14e89305283'
  says: the token claims pay out
  for:
  - what
- id: sym
  call: '0xa16a609ff4e1a15b6ccb469e7a5dd14e89305283'
  fn: symbol()(string)
  is: SPUME
  says: the claim token is SPUME
  for:
  - what
- id: bal
  call: '0xa16a609ff4e1a15b6ccb469e7a5dd14e89305283'
  fn: balanceOf(address)(uint256)
  args:
  - '0x92c9c7c2c0d612e68ba39c5e886854ee3c9e00fd'
  is: 999986485499000000
  says: the contract holds 0.99999 SPUME (18 decimals)
  for:
  - what
- id: count
  call: '0x92c9c7c2c0d612e68ba39c5e886854ee3c9e00fd'
  fn: claimedCount()(uint256)
  is: 0
  says: no claim has been recorded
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
- who: r-92c9c7c2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17): TokenClaim (verified) pays SPUME only when the signature
    recovers to its stored signer, which is the admin''s own plain account (nonce 65); the admin replaces it with
    setSigner by a direct call and can recover tokens with emergencyWithdraw. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: claims pay only when ecrecover returns the stored signer, which is the admin's plain account, and the admin replaces it with setSigner by a direct call. A PQ-17 notice at INFORMATIONAL."
  claims: "7901054db1e4e59151dbc85f19f79718e85a1f29df7f392f4a028c138052fc0f"
related: []
---

## What happens

This contract pays out SPUME tokens to callers who show an ECDSA signature from one stored signer key. If that key's account takes real code, claims fail until the admin sets a new signer; an EIP-7702 delegation keeps working. It holds about 1 SPUME and has recorded no claim.

## Evidence

- [claimTokens and refund](https://etherscan.io/address/0x92c9c7c2c0d612e68ba39c5e886854ee3c9e00fd#code) recover the signature with ecrecover and require the stored signer.
- [setSigner](https://etherscan.io/address/0x92c9c7c2c0d612e68ba39c5e886854ee3c9e00fd#code) lets the admin replace the signer; at the block the admin and the signer are the same account.

## Reviewer notes

### Mechanism

claimTokens (lines 502-540) and refund (lines 543-575) hash the caller, amount, round and this address with the Ethereum signed-message prefix, recover the signer with ecrecover (line 596) and require it to equal the stored signer (lines 517, 559). setSigner (lines 425-429) replaces the signer when msg.sender is the admin; it rejects the zero address. The admin check is a plain msg.sender comparison, so an admin account with real code can still call it. At block 26,438,999 the admin and the signer are both 0x6bee425f...cda9, an account with no code and nonce 65. The claim round is 220,829, claims opened at 1,661,781,600 and the refund window ended at 1,661,788,800 (both 2022); setConfig can move those times. The contract holds 0.999986485499 SPUME (18 decimals) and no USDT or ETH; claimedCount is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with real code: recoverSigner (lines 585-597) only calls ecrecover.
- Ruled out: an unset signer: signer() is 0x6bee425f...cda9 at the block, and setSigner rejects the zero address.
- Ruled out: a fixed gas amount for the recovery: the source uses the ecrecover builtin, which forwards all gas.
- Ruled out: a closed path: claims are open at the block (round 220,829, start time passed); the admin can also sweep any token with emergencyWithdraw (lines 486-494).
- Ruled out: copies: the dossier lists none to compare.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
