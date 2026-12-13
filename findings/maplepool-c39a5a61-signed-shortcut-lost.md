---
id: maplepool-c39a5a61-signed-shortcut-lost
format: 2
title: 'Maple USDC1 pool shares: holders whose accounts take real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc39a5a616f0ad1ff45077fa2de3f79ab8eb8b8b9'
  name: MaplePool
  code: verified
  code_url: https://etherscan.io/address/0xc39a5a616f0ad1ff45077fa2de3f79ab8eb8b8b9#code
  copies: 20
  family: 956de3faef86e1921d332291583ec9ad
  upgradeable: 'no'
value:
  usd: 60356
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xc39a5a616f0ad1ff45077fa2de3f79ab8eb8b8b9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc39a5a616f0ad1ff45077fa2de3f79ab8eb8b8b9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xc39a5a616f0ad1ff45077fa2de3f79ab8eb8b8b9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc39a5a616f0ad1ff45077fa2de3f79ab8eb8b8b9'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xc39a5a616f0ad1ff45077fa2de3f79ab8eb8b8b9'
  file: MaplePool.sol
  line: 641
  has: address recoveredAddress_ = ecrecover(digest_, v_, r_, s_);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc39a5a616f0ad1ff45077fa2de3f79ab8eb8b8b9'
  file: MaplePool.sol
  line: 643
  has: require(recoveredAddress_ == owner_ && owner_ != address(0), "ERC20:P:INVALID_SIGNATURE");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0xc39a5a616f0ad1ff45077fa2de3f79ab8eb8b8b9'
  file: MaplePool.sol
  line: 603
  has: function approve(address spender_, uint256 amount_)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: supply-then
  call: '0xc39a5a616f0ad1ff45077fa2de3f79ab8eb8b8b9'
  fn: totalSupply()(uint256)
  at: 26300000
  is: 215751843630544
  says: the share supply at an earlier block
  for:
  - what
- id: supply-now
  call: '0xc39a5a616f0ad1ff45077fa2de3f79ab8eb8b8b9'
  fn: totalSupply()(uint256)
  is: 207465769291078
  says: 'the share supply differs at the pinned block: the pool is in use'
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner_ (MaplePool.sol:641-643), no ERC-1271 selector in the code, and direct approve (line 603) remains; PQ-19 fits."
  claims: "b2e65e60490a80f22bb9e78a4587752a20ef73165bc00cae50d5332a6ef781af"
related: []
---

## What happens

The pool's share token lets a holder approve a spender with an ECDSA-signed permit or a direct approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc39a5a616f0ad1ff45077fa2de3f79ab8eb8b8b9#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xc39a5a616f0ad1ff45077fa2de3f79ab8eb8b8b9#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (MaplePool.sol, ERC20 base, line 618) builds its digest and recovers the signer on line 641; the recovered address must equal owner_ (line 643) before _approve. approve (line 603) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: an unused copy: totalSupply() changed between block 26,300,000 and the pinned block, so the pool is in use here.
- Ruled out: not the parent's token: this pool is a different deployment from the card it copies; name, symbol and supply were read here.
- Ruled out: depositWithPermit and mintWithPermit call the USDC permit, not this token's; they are outside this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
