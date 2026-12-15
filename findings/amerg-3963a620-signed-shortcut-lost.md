---
id: amerg-3963a620-signed-shortcut-lost
format: 2
title: AmerG holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3963a62009c56634f9b5f115f8db17c39d88b633'
  name: AmerG
  code: verified
  code_url: https://etherscan.io/address/0x3963a62009c56634f9b5f115f8db17c39d88b633#code
  copies: 2
  family: ea092ec217c0b874f00d1362496629b7
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x3963a62009c56634f9b5f115f8db17c39d88b633'
  file: AmerG.sol
  line: 606
  has: require(holder == ecrecover(digest, v, r, s), "permit invalid");
  says: permit reverts unless the ECDSA-recovered address equals the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-fn
  source: '0x3963a62009c56634f9b5f115f8db17c39d88b633'
  file: AmerG.sol
  lines:
  - 590
  - 610
  has: _approve(holder, spender, amount);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-fn
  source: '0x3963a62009c56634f9b5f115f8db17c39d88b633'
  file: AmerG.sol
  lines:
  - 281
  - 285
  has: _approve(owner, spender, amount);
  says: approve sets an allowance from the caller's own account, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x3963a62009c56634f9b5f115f8db17c39d88b633'
  fn: totalSupply()(uint256)
  is: 7559729595982005616166
  says: the token has a supply held by its holders at this address
  for:
  - what
  - whose
- id: name
  call: '0x3963a62009c56634f9b5f115f8db17c39d88b633'
  fn: name()(string)
  is: AmerG Stablecoin
  says: the token's name on chain is AmerG Stablecoin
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
- who: r-3963a620, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL migration notice: AmerG Stablecoin (supply about 7,560) permit is ecrecover only
    with no ERC-1271 path, approve and increaseAllowance are direct; not a proxy; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit requires holder == ecrecover (AmerG.sol:606), with no isValidSignature, pause or cap. approve (281-285) does the same act directly. Supply is nonzero and no other card is filed for this address."
  claims: "eb1069e56de090aada26d40ea233f8f33ae474fa653e528acce459fabb9614a4"
related: []
---

## What happens

The AmerG Stablecoin token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3963a62009c56634f9b5f115f8db17c39d88b633#code) recovers the signer with ecrecover and reverts unless it equals the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x3963a62009c56634f9b5f115f8db17c39d88b633#code) lets a holder set an allowance from its own account without a signature.

## Reviewer notes

### Mechanism

permit (AmerG.sol, lines 590-611) builds a DAI-style EIP-712 digest over holder, spender, nonce, expiry and allowed, requires holder == ecrecover(digest, v, r, s) (line 606), checks expiry and the holder's nonce, then sets the allowance to max or zero. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts with 'permit invalid'; an EIP-7702 delegated account still recovers. approve (lines 281-285) and increaseAllowance/decreaseAllowance set allowances by the holder's own call. There is no pause, cap or other guard on permit beyond expiry and nonce. The token has supply at the block (totalSupply about 7,559.7 tokens), and auth accounts can mint more (mint, line 567).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit (lines 590-611) compares only the recovered address, and the contract has no isValidSignature call.
- Ruled out: a fixed gas amount to the precompile: permit uses Solidity's ecrecover, which forwards all remaining gas.
- Ruled out: an unused address: totalSupply() is 7,559,729,595,982,005,616,166 base units at the block.
- Ruled out: a proxy or code others run: the address is not a proxy and holds its own balances; the old row says one more address runs this code, which this card does not cover.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
