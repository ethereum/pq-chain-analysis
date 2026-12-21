---
id: principaltoken-543d18d9-signed-shortcut-lost
format: 2
title: Napier PT holders whose accounts take real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; approve and setApprovalCollector still work by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x543d18d945966c5572089a2b6a59e4a81c587987'
  name: PrincipalToken
  project: napier-finance
  code: verified
  code_url: https://etherscan.io/address/0x543d18d945966c5572089a2b6a59e4a81c587987#code
  copies: 74
  family: a0f5eb37bf41dae39c64c1d574c3081b
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set allowances and collectors by direct call (approve, setApprovalCollector) before moving the account to
  real code.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0x543d18d945966c5572089a2b6a59e4a81c587987'
  file: node_modules/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-selector
  selector: '0x543d18d945966c5572089a2b6a59e4a81c587987'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-direct
  source: '0x543d18d945966c5572089a2b6a59e4a81c587987'
  file: node_modules/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: collector-direct
  source: '0x543d18d945966c5572089a2b6a59e4a81c587987'
  file: src/tokens/PrincipalToken.sol
  line: 549
  has: function setApprovalCollector(address collector, bool isApproved) external {
  says: setApprovalCollector approves a collector for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: collector-ecdsa
  source: '0x543d18d945966c5572089a2b6a59e4a81c587987'
  file: src/tokens/PrincipalToken.sol
  line: 591
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: permitCollector recovers the signer with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: supply-now
  call: '0x543d18d945966c5572089a2b6a59e4a81c587987'
  fn: totalSupply()(uint256)
  args: []
  is: '8947016'
  says: supply at the pinned block
  for:
  - what
- id: supply-then
  call: '0x543d18d945966c5572089a2b6a59e4a81c587987'
  fn: totalSupply()(uint256)
  args: []
  is: '8947016'
  at: 24000000
  says: same supply at block 24,000,000
  for:
  - what
- id: team
  source: '0x543d18d945966c5572089a2b6a59e4a81c587987'
  file: src/tokens/PrincipalToken.sol
  line: 54
  has: Napier CAN NOT change any roles
  says: the source names Napier Finance as the team behind the token
  for:
  - project
- id: maturity-read
  call: '0x543d18d945966c5572089a2b6a59e4a81c587987'
  fn: maturity()(uint256)
  args: []
  is: '1742050800'
  says: the PT's maturity is 2025-03-15
  for:
  - what
- id: decimals-read
  call: '0x543d18d945966c5572089a2b6a59e4a81c587987'
  fn: decimals()(uint8)
  args: []
  is: '6'
  says: the token has 6 decimals, so a supply of 8947016 is 8.947016
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-543d18d9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''matured'' is stated with no check; add maturity() = 1742050800 (March 2025), before
    the as-of date; what-3: 8.947016 needs decimals() = 6, read by no check; and ''has not moved since'' is shown
    only by two reads (24,000,000 and the pinned block), so say ''was the same at block 24,000,000 and at the pinned
    block'' (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Napier PT holders whose accounts take real code lose gasless permit. Napier''s matured PT-stataEthUSDT
    token sets an allowance through an ECDSA permit or a direct approve. A holder whose account takes real code
    loses permit and permitCollector, but keeps approve and setApprovalCollector. Its supply of 8.947016 was the
    same at block 24M and now. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter:
    disagree. Refuter''s objections applied.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit uses ecrecover == owner (ERC20.sol:448), permitCollector uses ECDSA.recover; direct approve and setApprovalCollector stay; no 1271 branch."
  claims: "acd3558583141ea9132da8b3f48c5069921c7783f9aa655e8a1e68dc1675212e"
related: []
---

## What happens

Napier's matured PT-stataEthUSDT token sets an allowance through an ECDSA permit or a direct approve. A holder whose account takes real code loses permit and permitCollector, but keeps approve and setApprovalCollector. Its supply of 8.947016 was the same at block 24M and now.

## Evidence

- [permit](https://etherscan.io/address/0x543d18d945966c5572089a2b6a59e4a81c587987#code) calls the ecrecover precompile and requires the result to equal the owner.
- [permitCollector](https://etherscan.io/address/0x543d18d945966c5572089a2b6a59e4a81c587987#code) recovers the owner with ECDSA; setApprovalCollector does the same act by a direct call.

## Reviewer notes

### Mechanism

PrincipalToken inherits Solady ERC20. permit (solady ERC20.sol lines 389-470) hashes the EIP-2612 digest, calls the ecrecover precompile with all gas and requires the returned address to equal owner; there is no ERC-1271 branch. permitCollector (PrincipalToken.sol 556-602) recovers with solady ECDSA.recover and requires signer == owner. The direct calls for the same acts are approve (ERC20.sol 186) and setApprovalCollector (PrincipalToken.sol 549) which act for msg.sender. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so both signed paths revert with InvalidPermit; an EIP-7702 delegation keeps recovering. Idle: supply is 8,947,016 (6 decimals) at block 24,000,000 and at the pinned block; the token matured 15 March 2025 and isSettled is false.

### Checks

- Header facts: this address alone, at block 26,438,999; 74 addresses run this code.
- Ruled out: a code-size or ERC-1271 branch for owners with code: the selector 0x1626ba7e is absent and permit goes straight to ecrecover.
- Ruled out: fixed gas for ecrecover (PQ-14): permit and ECDSA.recover forward all gas.
- Ruled out: other copies of this code (73 more addresses): not reviewed here, each has its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
