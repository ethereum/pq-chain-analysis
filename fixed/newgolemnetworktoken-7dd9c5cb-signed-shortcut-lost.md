---
id: newgolemnetworktoken-7dd9c5cb-signed-shortcut-lost
format: 2
title: GLM holders whose accounts take real code lose permit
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
  address: '0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429'
  name: NewGolemNetworkToken
  project: golem
  code: verified
  code_url: https://etherscan.io/address/0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429'
  fn: permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429'
  file: NewGolemNetworkToken.sol
  line: 623
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429'
  file: NewGolemNetworkToken.sol
  line: 644
  has: require(holder == ecrecover(digest, v, r, s), "Ngnt/invalid-permit");
  says: permit recovers the signer with ecrecover and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429'
  file: NewGolemNetworkToken.sol
  lines:
  - 339
  - 340
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429'
  fn: totalSupply()(uint256)
  is: '798774310620310497248425616'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429'
  fn: symbol()(string)
  is: GLM
  says: the token's symbol is GLM
  for:
  - what
- id: team
  source: '0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429'
  file: NewGolemNetworkToken.sol
  line: 589
  has: string public name = "Golem Network Token";
  says: the verified source names the token Golem Network Token
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7dd9c5cb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Golem Network Token (GLM, verified): permit checks the signer only with ecrecover, with no ERC-1271
    path; approve stays open. A PQ-19 migration notice, INFORMATIONAL (added at LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires holder == ecrecover with no ERC-1271 path (NewGolemNetworkToken.sol:644, no 1626ba7e/20c13b0b); direct approve (line 339) keeps the same act open"
  claims: "71c26bc9a369913cf16914ffc6c41ddffa999db7bebdc82dda63f6945c801e65"
related: []
---

## What happens

The GLM token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429#code) recovers the signer with ecrecover and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (NewGolemNetworkToken.sol, line 623) builds an EIP-712 digest over holder, spender, nonce, expiry and allowed, and requires on line 644 that ecrecover of the signature equals the holder; it then sets the allowance to the maximum or to zero. approve (line 339) sets the caller's own allowance to any amount, so the same act stays open by a direct call. Nothing in the code calls the holder's account: neither isValidSignature selector is in the runtime code. Under EIP-8151 ecrecover returns no address for an account with real code, so permit reverts for such a holder; an account with an EIP-7702 delegation still recovers. The ecrecover call is the compiler's own and forwards the available gas, so no fixed gas amount breaks by itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and permit (lines 623-648) has no such branch.
- Ruled out: an unused copy: totalSupply() at this address is 798,774,310,620,310,497,248,425,616 base units at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the source calls the ecrecover built-in, which the Solidity 0.5 compiler emits with the available gas, not a constant.
- Ruled out: a signature checked later on behalf of another party: permit only sets an allowance at once; the holder can change it again with approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
