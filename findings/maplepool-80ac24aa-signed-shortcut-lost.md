---
id: maplepool-80ac24aa-signed-shortcut-lost
format: 2
title: Syrup USDC holders whose accounts take real code lose permit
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
  address: '0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b'
  name: MaplePool
  code: verified
  code_url: https://etherscan.io/address/0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b#code
  copies: 20
  family: 956de3faef86e1921d332291583ec9ad
  upgradeable: 'no'
value:
  usd: 14496407
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - what
- id: recover
  source: '0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b'
  file: MaplePool.sol
  line: 641
  has: address recoveredAddress_ = ecrecover(digest_, v_, r_, s_);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b'
  file: MaplePool.sol
  line: 643
  has: require(recoveredAddress_ == owner_ && owner_ != address(0), "ERC20:P:INVALID_SIGNATURE");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b'
  file: MaplePool.sol
  lines:
  - 603
  - 605
  has: _approve(msg.sender, spender_, amount_);
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: name
  call: '0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b'
  fn: name()(string)
  is: Syrup USDC
  says: the token is named Syrup USDC
  for:
  - what
- id: supply
  call: '0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b'
  fn: totalSupply()(uint256)
  is: 726804509885843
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner match (MaplePool.sol:641,643), no isValidSignature; direct approve (line 603) remains, matching PQ-19."
  claims: "9d52ee450cbf73365e7da0a2c34c1d2c0421531c5c31a6631bed1cc904a0507b"
related: []
---

## What happens

The Syrup USDC token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (MaplePool.sol, line 618) builds its digest and recovers the signer on line 641; the recovered address must equal the holder (line 643) before the allowance is set. approve (line 603) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. This address is the Syrup USDC pool, a different deployment from the parent card's token; only the ERC20 permit code is shared.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code, and permit has no such branch (lines 618-648).
- Ruled out: another signed function: ecrecover appears once in the source (line 641).
- Ruled out: an unused copy: totalSupply() is non-zero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
