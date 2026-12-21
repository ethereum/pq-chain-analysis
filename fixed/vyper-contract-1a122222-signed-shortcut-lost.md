---
id: vyper-contract-1a122222-signed-shortcut-lost
format: 2
title: WBTC vault share holders lose signed approval once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only a way of signing is lost: a holder whose account takes real code still approves by a direct
  call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a12222299792bf0bd40e9e7bd87ba460ca7c15b'
  name: Vyper_contract
  code: verified
  code_url: https://etherscan.io/address/0x1a12222299792bf0bd40e9e7bd87ba460ca7c15b#code
  copies: 3
  family: f3e6aed5db1df91ffe68416a4f042e24
  upgradeable: 'no'
value:
  usd: 46
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve, not permit, before moving your account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1a12222299792bf0bd40e9e7bd87ba460ca7c15b'
  file: Vyper_contract.vy
  line: 781
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit requires the recovered address to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1a12222299792bf0bd40e9e7bd87ba460ca7c15b'
  file: Vyper_contract.vy
  lines:
  - 700
  - 711
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token
  call: '0x1a12222299792bf0bd40e9e7bd87ba460ca7c15b'
  fn: token()(address)
  is: '0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599'
  says: the vault's underlying token is WBTC
  for:
  - what
- id: supply
  call: '0x1a12222299792bf0bd40e9e7bd87ba460ca7c15b'
  fn: totalSupply()(uint256)
  is: '71500'
  says: 71,500 shares are outstanding
  for:
  - notes
- id: shutdown
  call: '0x1a12222299792bf0bd40e9e7bd87ba460ca7c15b'
  fn: emergencyShutdown()(bool)
  is: 'false'
  says: the vault is not in emergency shutdown
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a122222-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: permit (lines 745-786) builds the EIP-712 digest, recovers the signer with ecrecover and asserts
    it equals owner (line 781), then sets the allowance. There is no ERC-1271 branch. approve (lines 700-711) sets
    allowance[msg.sender][spender] directly. The vault''s token is WBTC and its total supply at the block is 71,500
    shares. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit asserts ecrecover == owner with no ERC-1271 branch, approve is the unsigned direct path, all checks re-ran OK; PQ-19 INFORMATIONAL fits and lengths are within limits."
  claims: "9d676fa9a7df55942f843569b4649389f28994c1da807fa53335a3a122f3b377"
related: []
---

## What happens

This WBTC vault lets a share holder approve a spender by signature with permit, which compares the recovered ECDSA address with the holder. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve still does the same by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0x1a12222299792bf0bd40e9e7bd87ba460ca7c15b#code) requires ecrecover of the signature to equal the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x1a12222299792bf0bd40e9e7bd87ba460ca7c15b#code) sets the caller's allowance directly, without a signature.

## Reviewer notes

### Mechanism

permit (lines 745-786) builds the EIP-712 digest, recovers the signer with ecrecover and asserts it equals owner (line 781), then sets the allowance. There is no ERC-1271 branch. approve (lines 700-711) sets allowance[msg.sender][spender] directly. The vault's token is WBTC and its total supply at the block is 71,500 shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 745-786).
- Ruled out: a fixed gas recovery: line 781 uses the Vyper ecrecover builtin with no gas amount written in the source.
- Ruled out: dormancy: the vault is not in emergency shutdown and has 71,500 shares outstanding.
- Ruled out: two other addresses run the same code; they are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
