---
id: htoken-356ccaf0-signed-shortcut-lost
format: 2
title: Hifi bond token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder with real code still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x356ccaf022be019e0989888877cb96c46bfdf935'
  name: HToken
  code: verified
  code_url: https://etherscan.io/address/0x356ccaf022be019e0989888877cb96c46bfdf935#code
  copies: 11
  family: 44dd8b30aee666fbc6a6667f293581f2
  upgradeable: 'no'
  admin: '0x6bf52806215652462b51d8ff2e4d5c05e4d75728'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: recover
  source: '0x356ccaf022be019e0989888877cb96c46bfdf935'
  file: '@prb/contracts/token/erc20/Erc20Permit.sol'
  line: 95
  has: address recoveredOwner = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x356ccaf022be019e0989888877cb96c46bfdf935'
  file: '@prb/contracts/token/erc20/Erc20Permit.sol'
  line: 100
  has: if (recoveredOwner != owner) {
  says: the recovered address must be the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x356ccaf022be019e0989888877cb96c46bfdf935'
  file: '@prb/contracts/token/erc20/Erc20.sol'
  lines:
  - 88
  - 89
  has: approveInternal(msg.sender, spender, amount);
  says: approve sets the caller's allowance directly
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x356ccaf022be019e0989888877cb96c46bfdf935'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens are in circulation at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-356ccaf0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hifi HToken (verified): permit accepts only an ECDSA signature (no ERC-1271, recovery with all
    gas); a holder whose account takes real code can still approve directly. Re-rated from LOW to INFORMATIONAL
    PQ-19. Supply is 0 at the block, but the bond is not matured (isMatured false; maturity 2026-12-18), so the
    BalanceSheet or depositUnderlying can mint to new holders: still a notice, not removed. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks (verified source lines and totalSupply 0) back the card. The permit is lost while a direct approve stays open, which fits PQ-19, migration-notice, INFORMATIONAL with impact liveness."
  claims: "3451933ccd5c936d12bc18f038d4fd90af51f0ae5c51ca414612c066adfa6c9d"
related: []
---

## What happens

This bond token lets a holder approve a spender by an ECDSA permit signature or by calling approve directly. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working, and approve stays open. At the block it has no tokens in circulation.

## Evidence

- [permit](https://etherscan.io/address/0x356ccaf022be019e0989888877cb96c46bfdf935#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x356ccaf022be019e0989888877cb96c46bfdf935#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Erc20Permit.permit (lines 70-105) builds the EIP-712 digest, recovers the signer with ecrecover (line 95) and reverts unless it equals the owner argument (line 100), then calls approveInternal. Erc20.approve (lines 88-91) calls approveInternal(msg.sender, ...) directly. Under EIP-8151 an owner whose account has real code gets no address back, so permit reverts for it, while approve from that account still works. totalSupply is zero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path: permit calls ecrecover only (lines 95-102).
- Ruled out: a fixed gas for the recovery: the source uses the ecrecover builtin, which forwards all gas.
- Ruled out: funds at stake: totalSupply() is 0 at the block, so no holder can use permit now.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
