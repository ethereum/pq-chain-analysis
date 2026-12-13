---
id: maplepool-87b65c4a-signed-shortcut-lost
format: 2
title: syrupUSDG holders whose accounts take real code lose permit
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
  address: '0x87b65c4aaffa76881f9e96f3e7ed945ddfc3cd7a'
  name: MaplePool
  code: verified
  code_url: https://etherscan.io/address/0x87b65c4aaffa76881f9e96f3e7ed945ddfc3cd7a#code
  copies: 3
  family: c7e1d806ba2ce24fae7dce72de58e48f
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
  bytecode: '0x87b65c4aaffa76881f9e96f3e7ed945ddfc3cd7a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x87b65c4aaffa76881f9e96f3e7ed945ddfc3cd7a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x87b65c4aaffa76881f9e96f3e7ed945ddfc3cd7a'
  file: MaplePool.sol
  line: 427
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x87b65c4aaffa76881f9e96f3e7ed945ddfc3cd7a'
  file: MaplePool.sol
  line: 450
  has: address recoveredAddress_ = ecrecover(digest_, v_, r_, s_);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x87b65c4aaffa76881f9e96f3e7ed945ddfc3cd7a'
  file: MaplePool.sol
  line: 452
  has: require(recoveredAddress_ == owner_ && owner_ != address(0), "ERC20:P:INVALID_SIGNATURE");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x87b65c4aaffa76881f9e96f3e7ed945ddfc3cd7a'
  file: MaplePool.sol
  line: 412
  has: function approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0x87b65c4aaffa76881f9e96f3e7ed945ddfc3cd7a'
  fn: symbol()(string)
  is: syrupUSDG
  says: the token's symbol is syrupUSDG
  for:
  - what
- id: supply
  call: '0x87b65c4aaffa76881f9e96f3e7ed945ddfc3cd7a'
  fn: totalSupply()(uint256)
  is: 300888863937959
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover (MaplePool.sol:450) and requires owner match (:452), no isValidSignature in source; direct approve (:412) remains, fitting PQ-19."
  claims: "828baf3d11a8bf6642baad502f48a57c75213fb704ded9519493e473bba558fe"
related: []
---

## What happens

The syrupUSDG token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x87b65c4aaffa76881f9e96f3e7ed945ddfc3cd7a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x87b65c4aaffa76881f9e96f3e7ed945ddfc3cd7a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (MaplePool.sol, line 427) builds its digest and recovers the signer on line 450; the recovered address must equal the holder (line 452) before the allowance is set. approve (line 412) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in this deployment's code.
- Ruled out: not in use: totalSupply() is nonzero at this address; its name and symbol (syrupUSDG) differ from the parent card's token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
