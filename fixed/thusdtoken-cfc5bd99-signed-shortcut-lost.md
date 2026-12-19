---
id: thusdtoken-cfc5bd99-signed-shortcut-lost
format: 2
title: THUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfc5bd99915aaa815401c5a41a927ab7a38d29cf'
  name: THUSDToken
  code: verified
  code_url: https://etherscan.io/address/0xcfc5bd99915aaa815401c5a41a927ab7a38d29cf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x87f005317692d05baa4193ab0c961c69e175f45f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 37
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xcfc5bd99915aaa815401c5a41a927ab7a38d29cf'
  file: contracts/THUSDToken.sol
  line: 317
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: check-owner
  source: '0xcfc5bd99915aaa815401c5a41a927ab7a38d29cf'
  file: contracts/THUSDToken.sol
  line: 318
  has: 'require(recoveredAddress == owner, ''THUSD: invalid signature'');'
  says: the recovered address must equal the owner, with no ERC-1271 fallback
  for:
  - evidence-1
  - what
- id: approve
  source: '0xcfc5bd99915aaa815401c5a41a927ab7a38d29cf'
  file: contracts/THUSDToken.sol
  line: 263
  has: function approve(address spender, uint256 amount) external override returns (bool) {
  says: approve sets an allowance by a direct call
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
- who: r-cfc5bd99, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: re-rated
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (THUSDToken.sol:317-318) uses ecrecover == owner with no ERC-1271 and no guard; approve (line 263) is the direct twin, matching PQ-19"
  claims: "5755ea24d5129170e94f1ef6119141dda6c9a0c6a22877b7ffb30846a48fc590"
related: []
---

## What happens

THUSD lets a holder approve a spender by signing a permit. The signature is checked with ecrecover only, never through ERC-1271. A holder whose account takes real code loses permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xcfc5bd99915aaa815401c5a41a927ab7a38d29cf#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0xcfc5bd99915aaa815401c5a41a927ab7a38d29cf#code) sets the same allowance with a direct call.

## Reviewer notes

### Mechanism

permit (THUSDToken.sol, lines 299-320) hashes the typed data, recovers with ecrecover and requires the result to equal owner, then calls _approve. There is no isValidSignature path. approve (line 263) does the same act by a direct call from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none (lines 299-320).
- Ruled out: a loss of the act itself: approve stays open to the holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
