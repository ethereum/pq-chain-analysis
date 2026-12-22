---
id: tokenv2-efa4b65e-signed-shortcut-lost
format: 2
title: TokenV2 permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; a holder still approves with a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xefa4b65e65f60a1be2e833da8b9accca4e9edc8f'
  name: TokenV2
  code: verified
  code_url: https://etherscan.io/address/0xefa4b65e65f60a1be2e833da8b9accca4e9edc8f#code
  copies: 1
  admin: '0xc7124c823e487c66f0a3902180419500aaacc9c6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Tell holders to approve directly, not by permit, before their accounts move to real code.
evidence_level: source
checks:
- id: name
  source: '0xefa4b65e65f60a1be2e833da8b9accca4e9edc8f'
  file: TokenV2.sol
  line: 41
  has: contract TokenV2 {
  says: the contract is named TokenV2
  for:
  - name
  - what
- id: rec
  source: '0xefa4b65e65f60a1be2e833da8b9accca4e9edc8f'
  file: TokenV2.sol
  lines:
  - 374
  - 375
  has: recovered != tokenOwner
  says: permit compares the ecrecover result with the holder and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xefa4b65e65f60a1be2e833da8b9accca4e9edc8f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x00'
  is: 'true'
  says: a holder whose account has code approves directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xefa4b65e65f60a1be2e833da8b9accca4e9edc8f'
  fn: totalSupply()(uint256)
  is: '100000000000000000'
  says: the token has a nonzero supply, so holders exist
  for:
  - what
- id: deadline
  source: '0xefa4b65e65f60a1be2e833da8b9accca4e9edc8f'
  file: TokenV2.sol
  line: 367
  has: if (block.timestamp > deadline) revert PermitExpired();
  says: the only other guard on permit is the signature's own deadline; there is no pause or switch
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xefa4b65e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit (no ERC-1271 branch: a same-call differential with and
    without code at the owner) while the direct approve still works; the card states its live or dormant state from
    guards read; unverified code stays a candidate at bytecode level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (TokenV2.sol:358-379) only checks the deadline, then ecrecover != tokenOwner reverts (374-375); approve (209) sets the same allowance directly, and the approve call check succeeds from a coded sender."
  claims: "1cde1787c26153b28086f270819099f83598b96c82a6c397d2c40f0a240b8c64"
related: []
---

## What happens

TokenV2's permit accepts only a signature that ecrecover ties to the holder. A holder whose account takes real code is no longer recovered, so permit reverts; an EIP-7702 delegation still is. Permit is live: its only other guard is the deadline. Approve from the holder still works.

## Evidence

- [permit](https://etherscan.io/address/0xefa4b65e65f60a1be2e833da8b9accca4e9edc8f#code) rejects any recovered address that is not the holder.

## Reviewer notes

### Mechanism

rec shows permit recovers with ecrecover and compares the result with the holder, with no other branch; approve shows the direct call from a holder with real code succeeds. deadline shows the only other guard is the expiry; supply shows the supply is not zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: rec shows permit has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
