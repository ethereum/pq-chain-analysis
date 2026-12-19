---
id: towns-000000fa-signed-shortcut-lost
format: 2
title: Towns holders lose permit and signed delegation if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder who moves to real code; approve and delegate by direct call keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000fa00b200406de700041cfc6b19bbfb4d13'
  name: Towns
  code: verified
  code_url: https://etherscan.io/address/0x000000fa00b200406de700041cfc6b19bbfb4d13#code
  copies: 1
  upgradeable: 'no'
  admin: '0x23b168657744124360d3553f3bc257f3e28cbaf9'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2719
impact: liveness
action: Tell holders that permit and delegateBySig stop working once their accounts take real code; they can call
  approve and delegate directly.
evidence_level: source
checks:
- id: code
  code: '0x000000fa00b200406de700041cfc6b19bbfb4d13'
  is: contract
  says: the token has code at the block
  for:
  - notes
- id: selpermit
  selector: '0x000000fa00b200406de700041cfc6b19bbfb4d13'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - what
- id: seldbs
  selector: '0x000000fa00b200406de700041cfc6b19bbfb4d13'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: delegateBySig is in the deployed code
  for:
  - what
- id: permitec
  source: '0x000000fa00b200406de700041cfc6b19bbfb4d13'
  file: node_modules/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: permitcmp
  source: '0x000000fa00b200406de700041cfc6b19bbfb4d13'
  file: node_modules/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x000000fa00b200406de700041cfc6b19bbfb4d13'
  file: node_modules/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: a holder can approve by direct call
  for:
  - action
  - justification
  - what
- id: dbsec
  source: '0x000000fa00b200406de700041cfc6b19bbfb4d13'
  file: node_modules/solady/src/tokens/ERC20Votes.sol
  line: 184
  has: signer := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: delegateBySig recovers the signer with the ecrecover precompile
  for:
  - evidence-2
  - what
- id: dbsuse
  source: '0x000000fa00b200406de700041cfc6b19bbfb4d13'
  file: node_modules/solady/src/tokens/ERC20Votes.sol
  line: 198
  has: _delegate(signer, delegatee);
  says: delegateBySig moves the recovered signer's votes
  for:
  - action
  - evidence-2
  - what
  - whose
- id: delegate
  source: '0x000000fa00b200406de700041cfc6b19bbfb4d13'
  file: node_modules/solady/src/tokens/ERC20Votes.sol
  line: 141
  has: _delegate(msg.sender, delegatee);
  says: a holder can delegate by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-000000fa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Towns token (verified): permit and delegateBySig recover with the ecrecover precompile only,
    with all remaining gas and no ERC-1271 path, beside direct approve and delegate. Re-rated LOW to INFORMATIONAL,
    PQ-19: only a holder whose account takes real code loses the signed shortcuts; an EIP-7702 delegation keeps
    recovering. Permit2''s fixed allowance on the token is listed as ruled out but not examined. Not a proxy, 0
    ETH, holds 1,000 of its own unpriced TOWNS. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verified permit and delegateBySig ECDSA-only beside direct approve and delegate; checks re-run ok"
  claims: "4532cd1d5067aa07e8cfc04fb372ded9017f9e4f5f87db7c5c85b2af57943b2b"
related: []
---

## What happens

The TOWNS token lets a holder approve a spender with a signed permit and pick a voting delegate with a signature. Both recover the signer with ECDSA, so a holder whose account takes real code loses them; an EIP-7702 delegation keeps working, and direct approve and delegate stay open.

## Evidence

- [permit](https://etherscan.io/address/0x000000fa00b200406de700041cfc6b19bbfb4d13#code) recovers the signer with ecrecover and reverts unless it equals the owner named in the call.
- [delegateBySig](https://etherscan.io/address/0x000000fa00b200406de700041cfc6b19bbfb4d13#code) delegates the recovered signer's votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

permit (solady ERC20.sol, lines 389-468) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and reverts with InvalidPermit unless the recovered address equals owner (line 454); it then sets the allowance. delegateBySig (solady ERC20Votes.sol, lines 145-199) recovers the signer the same way (line 184), checks its nonce and calls _delegate(signer, delegatee) (line 198). Neither asks a signer with code through ERC-1271. Under EIP-8151 the recovery returns nothing for an account with real code, so both revert for that holder. approve (ERC20.sol line 186) and delegate (ERC20Votes.sol line 141, _delegate(msg.sender, ...)) do the same acts for the caller with no signature. The gas given to the precompile is gas(), not a constant. The token is not upgradeable; its owner is 0x23b168657744124360d3553f3bc257f3e28cbaf9 and owner functions concern minting and inflation, not these paths.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: both recoveries forward gas() to the precompile (ERC20.sol line 448, ERC20Votes.sol line 184).
- Ruled out: an ERC-1271 path in permit or delegateBySig: none in those functions.
- Ruled out: a lock: approve and delegate act for msg.sender without a signature, so nothing is locked.
- Ruled out: Permit2 (0x000000000022d473030f116dDEE9F6B43aC78BA3) has a fixed infinite allowance on this token (ERC20.sol lines 125, 172); it checks signatures in its own code, which is outside this card.
- Ruled out: the dossier's example recovery transaction 0xb5463a76... goes to the CoW settlement contract, which bundles other signed steps; it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
