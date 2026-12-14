---
id: apefitoken-23a5594e-signed-shortcut-lost
format: 2
title: Ape Finance token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23a5594ec077475cc466367d0b05222da206b906'
  name: ApeFiToken
  code: verified
  code_url: https://etherscan.io/address/0x23a5594ec077475cc466367d0b05222da206b906#code
  copies: 3
  family: ae6b35eed97852fba41d8b5559723dc1
  upgradeable: 'no'
  admin: '0x02ca76e87779412a77ee77c3600d72f68b9ea68c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x23a5594ec077475cc466367d0b05222da206b906'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer by ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x23a5594ec077475cc466367d0b05222da206b906'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply-now
  call: '0x23a5594ec077475cc466367d0b05222da206b906'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token exists at the block
  for:
  - what
- id: supply-old
  call: '0x23a5594ec077475cc466367d0b05222da206b906'
  fn: totalSupply()(uint256)
  is: '0'
  at: 20000000
  says: none existed at block 20,000,000 either
  for:
  - what
- id: minter-now
  call: '0x23a5594ec077475cc466367d0b05222da206b906'
  fn: minter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no minter is set, so none can be minted
  for:
  - what
- id: owner-live
  code: '0x02ca76e87779412a77ee77c3600d72f68b9ea68c'
  is: contract
  says: owner is a contract that can call setMinter
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-23a5594e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: say the owner (a live contract) can still set a minter, so the idleness is not permanent
    (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter disagree; what-3: true as stated, but incomplete: owner is a live contract that can call
    setMinter, so supply can start; the card should say so. Resolved: the card was corrected with the refuter''s
    checks and wording.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20Permit.sol:64) recovers by ECDSA only with no ERC-1271; approve (ERC20.sol:136) is the direct call; setMinter is onlyOwner, minter unset, supply 0."
  claims: "88ee37139fb37f3291369c5bb0e12a009a98d254857da5c629b167039c7c7c5d"
related: []
---

## What happens

The token sets an allowance by a signed permit or by a direct approve call. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. At the block the supply is zero and no minter is set, so nobody holds it yet; the owner is a contract that can set one.

## Evidence

- [permit](https://etherscan.io/address/0x23a5594ec077475cc466367d0b05222da206b906#code) accepts only a signature that ECDSA-recovers to the owner.
- [approve](https://etherscan.io/address/0x23a5594ec077475cc466367d0b05222da206b906#code) is a direct call that sets the same allowance.

## Reviewer notes

### Mechanism

permit (draft-ERC20Permit.sol, lines 49-67) hashes the typed data, recovers with ECDSA.recover and requires the result equals owner; it never asks an owner with code through ERC-1271. Under EIP-8151 recovery returns nothing for an owner with real code. approve (ERC20.sol line 136) sets the allowance by the caller, so only the signed path is lost.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 49-67).
- Ruled out: a loss of funds: approve and transfer need no signature.
- Ruled out: use today: supply is zero at blocks 20,000,000 and 26,438,999 and minter is unset; copies of the code are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
