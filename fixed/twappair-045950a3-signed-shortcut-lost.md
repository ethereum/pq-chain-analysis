---
id: twappair-045950a3-signed-shortcut-lost
format: 2
title: Integral pair LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x045950a37c59d75496bb4af68c05f9066a4c7e27'
  name: TwapPair
  code: verified
  code_url: https://etherscan.io/address/0x045950a37c59d75496bb4af68c05f9066a4c7e27#code
  copies: 15
  family: 7c843a051072ba532c1b17eba05f4aa8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0x045950a37c59d75496bb4af68c05f9066a4c7e27'
  file: contracts/libraries/AbstractERC20.sol
  line: 109
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x045950a37c59d75496bb4af68c05f9066a4c7e27'
  file: contracts/libraries/AbstractERC20.sol
  line: 110
  has: recoveredAddress == owner
  says: the recovered address must equal the owner argument; no ERC-1271 call follows
  for:
  - evidence-1
  - what
- id: approve
  source: '0x045950a37c59d75496bb4af68c05f9066a4c7e27'
  file: contracts/libraries/AbstractERC20.sol
  line: 58
  has: function approve(address spender, uint256 value) external override returns (bool) {
  says: approve sets the allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply-now
  call: '0x045950a37c59d75496bb4af68c05f9066a4c7e27'
  fn: totalSupply()(uint256)
  is: '0'
  says: no liquidity token exists at the pinned block
  for:
  - what
- id: supply-before
  call: '0x045950a37c59d75496bb4af68c05f9066a4c7e27'
  fn: totalSupply()(uint256)
  is: '0'
  at: 22000000
  says: none existed at block 22,000,000 either
  for:
  - what
- id: mint-gate
  source: '0x045950a37c59d75496bb4af68c05f9066a4c7e27'
  file: contracts/TwapPair.sol
  line: 133
  has: require(canTrade(msg.sender), 'TP0C');
  says: mint requires the caller to pass canTrade
  for:
  - what
- id: can-trade
  source: '0x045950a37c59d75496bb4af68c05f9066a4c7e27'
  file: contracts/TwapPair.sol
  line: 107
  has: return user == trader || user == factory;
  says: canTrade accepts only the trader or the factory
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-045950a3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Integral pair LP holders whose accounts take real code lose permit. This Integral pair''s liquidity
    token lets a holder approve a spender with an ECDSA permit or a direct approve call. A holder whose account
    takes real code can no longer use permit; an EIP-7702 delegation keeps working. No liquidity tokens exist now,
    and only its trader or factory can mint. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness,
    whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit uses ecrecover and requires recovered==owner (AbstractERC20.sol:109-110), no ERC-1271 path, direct approve remains; PQ-19 fits."
  claims: "101457b83a4ba216f3d200e35a7ff856c084139d5497d38f32bd1a0020817caa"
related: []
---

## What happens

This Integral pair's liquidity token lets a holder approve a spender with an ECDSA permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No liquidity tokens exist now, and only its trader or factory can mint.

## Evidence

- [permit](https://etherscan.io/address/0x045950a37c59d75496bb4af68c05f9066a4c7e27#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x045950a37c59d75496bb4af68c05f9066a4c7e27#code) does the same act with a direct call from the holder.

## Reviewer notes

### Mechanism

AbstractERC20.permit (lines 92-112) hashes the permit, calls ecrecover and requires the result to be nonzero and equal to the owner argument; it never asks the owner's own code (no ERC-1271 path). approve (line 58) sets the allowance for msg.sender with no signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit fails for that owner and approve still works. The pair's LP token has total supply zero at blocks 22,000,000 and 26,438,999, so no holder exists yet; mint is gated to the trader or the factory (TwapPair lines 106-108 and 133).

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: a hidden second signature path: ecrecover appears once in the source, in permit.
- Ruled out: copies of this code (14 other pair addresses) are separate cards; this address's own supply is zero, read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
