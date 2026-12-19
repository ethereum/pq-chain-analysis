---
id: erc4626hyperdrive-d3e2fc96-signed-shortcut-lost
format: 2
title: Hyperdrive pool holders whose accounts take real code lose approval by signature
status: confirmed
severity: INFORMATIONAL
justification: Signed operator approval stops for an account with real code; setApprovalForAll still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3e2fc96f34348a85cdcf0c528d4096dd9f400cc'
  name: ERC4626Hyperdrive
  code: verified
  code_url: https://etherscan.io/address/0xd3e2fc96f34348a85cdcf0c528d4096dd9f400cc#code
  copies: 8
  family: 810248c64658d70a97407c5ffd9a3997
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set operator approvals with setApprovalForAll before moving the account to real code; permitForAll then
  stops counting.
evidence_level: source
checks:
- id: ecrecover
  source: '0xd3e2fc96f34348a85cdcf0c528d4096dd9f400cc'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  line: 226
  has: address signer = ecrecover(structHash, v, r, s);
  says: the signer of permitForAll is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd3e2fc96f34348a85cdcf0c528d4096dd9f400cc'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  line: 227
  has: if (signer != owner) {
  says: the recovered address must equal the owner named in the call; no ERC-1271 branch follows
  for:
  - evidence-1
  - justification
  - what
- id: apply
  source: '0xd3e2fc96f34348a85cdcf0c528d4096dd9f400cc'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  line: 237
  has: _isApprovedForAll[owner][spender] = _approved;
  says: a valid signature sets the owner's approval for all assets
  for:
  - evidence-1
- id: direct
  source: '0xd3e2fc96f34348a85cdcf0c528d4096dd9f400cc'
  file: contracts/src/external/HyperdriveTarget0.sol
  lines:
  - 146
  - 148
  has: function setApprovalForAll(address operator, bool approved) external {
  says: setApprovalForAll sets the caller's own approval with no signature
  for:
  - action
  - justification
  - what
- id: wrapper
  source: '0xd3e2fc96f34348a85cdcf0c528d4096dd9f400cc'
  file: contracts/src/external/Hyperdrive.sol
  lines:
  - 352
  - 354
  has: target0.delegatecall(
  says: the pool's permitForAll delegatecalls target0's permitForAll
  for:
  - what
- id: selector
  selector: '0xd3e2fc96f34348a85cdcf0c528d4096dd9f400cc'
  fn: permitForAll(address,address,bool,uint256,uint8,bytes32,bytes32)
  says: the deployed pool has the permitForAll function
  for:
  - what
- id: t0addr
  call: '0xd3e2fc96f34348a85cdcf0c528d4096dd9f400cc'
  fn: target0()(address)
  is: '0xEf12aa6376B03477d72E16C14992C7743ACC16E8'
  says: the pool delegates to this target0 contract
  for:
  - what
- id: target0
  selector: '0xef12aa6376b03477d72e16c14992c7743acc16e8'
  fn: permitForAll(bytes32,bytes32,address,address,bool,uint256,uint8,bytes32,bytes32)
  says: the deployed target0 the pool delegates to has the permitForAll function
  for:
  - what
- id: lp-supply-now
  call: '0xd3e2fc96f34348a85cdcf0c528d4096dd9f400cc'
  fn: totalSupply(uint256)(uint256)
  args:
  - 0
  is: '64453479050262318252'
  says: the pool's LP supply at the pinned block
  for:
  - what
- id: lp-supply-early
  call: '0xd3e2fc96f34348a85cdcf0c528d4096dd9f400cc'
  fn: totalSupply(uint256)(uint256)
  args:
  - 0
  is: '64453479050262318252'
  at: 21500000
  says: 'the same LP supply 4.9 million blocks earlier: nothing has moved since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d3e2fc96, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what: the card must say the pool is dormant (LP supply and reserves unchanged since block 21,500,000,
    no longs or shorts), with checks lp-supply-now and lp-supply-early (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Hyperdrive pool holders whose accounts take real code lose approval by signature. The pool lets a
    holder approve an operator by signature (permitForAll). The signer is recovered with ecrecover, never asked
    through ERC-1271. A holder whose account takes real code loses it; setApprovalForAll still works, and a 7702
    delegation too. The LP supply is unchanged since block 21.5M. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost),
    impact liveness, whose None. Refuter: disagree. Dormancy sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _permitForAll recovers with ecrecover and requires signer == owner (HyperdriveMultiToken.sol:226-227), no ERC-1271; direct setApprovalForAll exists; checks pass, no duplicate."
  claims: "9c3a746ad817249eba0a5b9820260b5fd82e7ba9f0bf15c9ef6c7dc224b57536"
related: []
---

## What happens

The pool lets a holder approve an operator by signature (permitForAll). The signer is recovered with ecrecover, never asked through ERC-1271. A holder whose account takes real code loses it; setApprovalForAll still works, and a 7702 delegation too. The LP supply is unchanged since block 21.5M.

## Evidence

- [_permitForAll](https://etherscan.io/address/0xd3e2fc96f34348a85cdcf0c528d4096dd9f400cc#code) recovers the signer with ecrecover and approves for that owner if it matches.

## Reviewer notes

### Mechanism

permitForAll (Hyperdrive.sol, lines 343-370) delegatecalls HyperdriveTarget0.permitForAll to the pool's target0 (0xef12aa63...), which calls _permitForAll (HyperdriveMultiToken.sol, lines 188-241). It builds the EIP-712 digest, runs ecrecover (line 226) and requires the result to equal the owner argument (line 227), then sets _isApprovedForAll[owner][spender] (line 237). No branch asks an account with code. setApprovalForAll (HyperdriveTarget0.sol, line 146) sets the same flag for msg.sender with no signature. An approved operator can move the owner's pool positions (_transferFrom, line 89). Target0's own source is not in the dossier; it is the same Hyperdrive release (version v1.0.19 on the pool) and the deployed target0 has the permitForAll selector. Activity: the dossier shows no call to the pool in the last 90 days; no check backs it, so the card does not say it. The pool holds vault shares (totalShares nonzero) but the tool prices none.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: a replaceable signer key: the recovered address is compared with the owner argument, not a stored key (HyperdriveMultiToken.sol line 227).
- Ruled out: a fixed gas amount for ecrecover: the code uses the ecrecover builtin with no gas limit.
- Ruled out: other copies of this code (7 more addresses): each is its own card; this one is the pool at this address, not an unused target.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
