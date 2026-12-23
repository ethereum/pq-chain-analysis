---
id: token-519f50c5-signed-shortcut-lost
format: 2
title: Token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; approve by a direct call stays open
  to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x519f50c5d37741418a1e38467231680d3cd1553a'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x519f50c5d37741418a1e38467231680d3cd1553a#code
  copies: 7
  family: dd0474ed7785f095e5264a54f07cb19f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly, not permit, once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: recover
  source: '0x519f50c5d37741418a1e38467231680d3cd1553a'
  file: Token.sol
  line: 1038
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x519f50c5d37741418a1e38467231680d3cd1553a'
  file: Token.sol
  line: 1039
  has: require(recoveredAddress != address(0) && owner == recoveredAddress
  says: the recovered address must be non-zero and equal to the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x519f50c5d37741418a1e38467231680d3cd1553a'
  file: Token.sol
  line: 1041
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: permit-nopause
  source: '0x519f50c5d37741418a1e38467231680d3cd1553a'
  file: Token.sol
  line: 1017
  has: ) public {
  says: permit carries no pause or role modifier
  for:
  - notes
- id: approve-direct
  source: '0x519f50c5d37741418a1e38467231680d3cd1553a'
  file: Token.sol
  line: 390
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-paused
  source: '0x519f50c5d37741418a1e38467231680d3cd1553a'
  file: Token.sol
  line: 889
  has: function approve(address spender, uint256 value) public whenNotPaused returns (bool) {
  says: approve runs only while the token is not paused
  for:
  - evidence-2
- id: deadline
  source: '0x519f50c5d37741418a1e38467231680d3cd1553a'
  file: Token.sol
  line: 1018
  has: require(deadline == 0 || deadline >= block.timestamp
  says: permit's only time guard is the signer's own deadline
  for:
  - notes
- id: no-1271
  bytecode: '0x519f50c5d37741418a1e38467231680d3cd1553a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x519f50c5d37741418a1e38467231680d3cd1553a'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - what
- id: permit-sel
  selector: '0x519f50c5d37741418a1e38467231680d3cd1553a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - notes
- id: paused
  call: '0x519f50c5d37741418a1e38467231680d3cd1553a'
  fn: paused()(bool)
  is: false
  says: the token is not paused, so approve and transferFrom run
  for:
  - evidence-2
  - what
- id: supply
  call: '0x519f50c5d37741418a1e38467231680d3cd1553a'
  fn: totalSupply()(uint256)
  is: 100000000000000000000
  says: 'tokens were minted at this address (1e20 base units): it was set up here and is not an unused implementation'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-519f50c5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the token''s permit accepts only the owner''s
    ECDSA signature; approve stays (not paused). Live. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (Token.sol 1038-1041) needs ecrecover to equal owner with no ERC-1271 path; approve (390, 889) stays a direct twin and paused() is false at the block"
  claims: "786392e9a9a1f350db301b3b7a06d8610508c86270cbcd991fff9ef24ed2c4d0"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. Permit needs the recovered address to be the holder and never asks the holder's code, so a holder whose account takes real code loses it; a 7702 delegation keeps it. It is not paused at the block.

## Evidence

- [permit](https://etherscan.io/address/0x519f50c5d37741418a1e38467231680d3cd1553a#code) recovers the signer with ecrecover and requires it to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0x519f50c5d37741418a1e38467231680d3cd1553a#code) sets the caller's allowance by a direct call while the token is not paused.

## Reviewer notes

### Mechanism

permit (Token.sol 1009-1042) checks the deadline (0 means none), builds the EIP-712 digest with the owner's permitNonces counter, recovers the signer with ecrecover (1038), requires it to be non-zero and equal to owner (1039) and calls _approve (1041). It has no pause modifier (1017). The direct twin is approve (389-392), overridden with whenNotPaused (889), which sets the caller's own allowance; increaseAllowance and decreaseAllowance do the same. Under EIP-8151 a holder with real code recovers to nothing, so permit reverts for it while approve keeps working. The guards on the signed path are the deadline and the nonce, both chosen by the signer; the pause flag does not gate permit but gates approve and transferFrom.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (1009-1042), and the flattened source has no isValidSignature.
- Ruled out: PQ-16/PQ-17/PQ-21: the recovered address is compared with the owner named in the call, and the same act is open by approve; PQ-19 fits.
- Ruled out: other addresses running this code are their own rows and are not judged here.
- Ruled out: an unused implementation: the token was built by its constructor and totalSupply at the block is 1e20, so it is set up and in use at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
