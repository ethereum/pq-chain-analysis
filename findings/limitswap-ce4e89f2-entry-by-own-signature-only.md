---
id: limitswap-ce4e89f2-entry-by-own-signature-only
format: 2
title: LimitSwap orders stop filling when the maker's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves its account to real code; the taker sends the fill and cannot make the
  maker vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce4e89f23de35e2071c60ef98ff3bac77847ebff'
  name: LimitSwap
  code: verified
  code_url: https://etherscan.io/address/0xce4e89f23de35e2071c60ef98ff3bac77847ebff#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell makers to finish open orders before moving their accounts to real code; no function lets them fill
  their own order.
evidence_level: source
checks:
- id: ecrecover
  source: '0xce4e89f23de35e2071c60ef98ff3bac77847ebff'
  file: limit.sol
  line: 112
  has: address user = ecrecover(h, v, r, s);
  says: checkValidSwap recovers the order signer with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0xce4e89f23de35e2071c60ef98ff3bac77847ebff'
  file: limit.sol
  line: 114
  has: require(user == swap.user, "ecrecover fail");
  says: the recovered signer must equal the order user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: not-self
  source: '0xce4e89f23de35e2071c60ef98ff3bac77847ebff'
  file: limit.sol
  line: 115
  has: require(msg.sender != user, "taking own order");
  says: the user cannot be the caller filling its own order
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mm
  source: '0xce4e89f23de35e2071c60ef98ff3bac77847ebff'
  file: limit.sol
  line: 116
  has: require(swap.mm == address(0) || msg.sender == swap.mm, "not the otc executor");
  says: the fill must come from the named market maker or an open caller
  for:
  - evidence-1
  - what
- id: execute
  source: '0xce4e89f23de35e2071c60ef98ff3bac77847ebff'
  file: limit.sol
  line: 129
  has: checkValidSwap(swap, sig);
  says: ExecuteSwap checks the signature before moving tokens
  for:
  - action
  - what
- id: transfer
  source: '0xce4e89f23de35e2071c60ef98ff3bac77847ebff'
  file: limit.sol
  lines:
  - 141
  - 145
  has: IERC20(swap.t1).safeTransferFrom(
  says: the fill moves the user t1 tokens to the caller
  for:
  - what
- id: no-1271
  bytecode: '0xce4e89f23de35e2071c60ef98ff3bac77847ebff'
  has: 1626ba7e
  says: the runtime code holds no ERC-1271 isValidSignature selector
  absent: true
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xce4e89f23de35e2071c60ef98ff3bac77847ebff'
  has: 20c13b0b
  says: the runtime code holds no legacy isValidSignature selector
  absent: true
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - evidence-2
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ce4e89f2, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LimitSwap (verified source): checkValidSwap recovers the order signer and requires user == swap.user,
    forbids msg.sender == user and requires the market maker or open caller; ExecuteSwap moves the user t1 to the
    taker. The taker sends, so the maker cannot vouch. PQ-21 INFORMATIONAL, liveness, unfixed third-party. Author
    and refuter agreed; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "b49e56e8c3022e11e9cd7634b29d3819e4b7258be774f25747e6d4e02a960240"
related: []
---

## What happens

LimitSwap fills a signed order only when the signature recovers to the order's user, and the caller cannot be that user. The market maker sends the fill, so a user with real code cannot have its order filled: it cannot vouch there. Its tokens stay in its wallet; an EIP-7702 delegation still works.

## Evidence

- [checkValidSwap](https://etherscan.io/address/0xce4e89f23de35e2071c60ef98ff3bac77847ebff#code) recovers the order signer and requires it to equal swap.user, and forbids the user as caller.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

checkValidSwap (limit.sol 105-121) recovers the user with ecrecover (112), requires user == swap.user (114), requires msg.sender != user (115) and swap.mm == 0 or msg.sender == swap.mm (116), checks expiry and reuse. ExecuteSwap (124-148) calls checkValidSwap, transfers t2 to the user and t1 from the user to msg.sender (141). No ERC-1271 selector is in the runtime code. The taker sends the fill; the user cannot vouch in that transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code
- Ruled out: Direct path: the user is forbidden as caller and no function fills an order for them without the signature
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that fills
- Ruled out: Unused implementation: this is the contract in use, verified source, not a proxy
- Ruled out: Fixed gas (PQ-14): checkValidSwap calls the ecrecover builtin with all gas

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
