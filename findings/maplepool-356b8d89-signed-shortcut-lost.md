---
id: maplepool-356b8d89-signed-shortcut-lost
format: 2
title: Syrup USDT holders whose accounts take real code lose permit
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
  address: '0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d'
  name: MaplePool
  code: verified
  code_url: https://etherscan.io/address/0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d#code
  copies: 20
  family: 956de3faef86e1921d332291583ec9ad
  upgradeable: 'no'
value:
  usd: 10730146
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d'
  file: MaplePool.sol
  line: 618
  has: function permit(address owner_, address spender_
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d'
  file: MaplePool.sol
  line: 641
  has: address recoveredAddress_ = ecrecover(digest_, v_, r_, s_);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d'
  file: MaplePool.sol
  line: 643
  has: require(recoveredAddress_ == owner_ && owner_ != address(0)
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d'
  file: MaplePool.sol
  line: 603
  has: function approve(address spender_, uint256 amount_)
  says: approve is a direct call of the holder, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d'
  fn: name()(string)
  is: Syrup USDT
  says: the token is named Syrup USDT
  for:
  - what
- id: supply
  call: '0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d'
  fn: totalSupply()(uint256)
  is: 204857066148430
  says: 'the token has a supply here: it is in use'
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner match (MaplePool.sol:641,643), no ERC-1271 selector in bytecode, and direct approve (line 603) remains: PQ-19 holds."
  claims: "590fa64b452ed5c5498178639f3061bfca16a4b27ab271a589a2b856ed63fb9f"
related: []
---

## What happens

The Syrup USDT pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (MaplePool.sol, line 618) builds its digest and recovers the signer with ecrecover on line 641; the recovered address must equal owner_ (line 643) before _approve runs. approve (line 603) sets the caller's own allowance. Neither isValidSignature selector is in the deployed code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code and permit has none (lines 618-649).
- Ruled out: an unused copy: totalSupply() is 204857066148430 base units here and the token is named Syrup USDT, a different deployment from the parent card's.
- Ruled out: another signed function: the only ecrecover in the source is in permit (line 641); depositWithPermit-style helpers call the asset's permit, not this token's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
