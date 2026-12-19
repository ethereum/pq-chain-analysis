---
id: sportsicon-e519a01a-signed-shortcut-lost
format: 2
title: SportsIcon permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: a holder that moves to real code loses permit, and approve still sets the same
  allowance.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe519a01a5fab7432bbe25a1433d62041c20d2d33'
  name: SportsIcon
  code: verified
  code_url: https://etherscan.io/address/0xe519a01a5fab7432bbe25a1433d62041c20d2d33#code
  copies: 2
  family: d98291b0b3d86f5c93b975de835e032b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; approve still works, as does an EIP-7702
  delegation.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe519a01a5fab7432bbe25a1433d62041c20d2d33'
  file: SportsIcon.sol
  line: 949
  has: address signer = ecrecover(hash, v, r, s);
  says: the permit signature is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe519a01a5fab7432bbe25a1433d62041c20d2d33'
  file: SportsIcon.sol
  line: 868
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xe519a01a5fab7432bbe25a1433d62041c20d2d33'
  file: SportsIcon.sol
  line: 871
  has: _approve(owner, spender, amount);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-2
  - what
- id: deadline
  source: '0xe519a01a5fab7432bbe25a1433d62041c20d2d33'
  file: SportsIcon.sol
  line: 814
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's time guard is the signer's own deadline argument
  for:
  - what
- id: nonce
  source: '0xe519a01a5fab7432bbe25a1433d62041c20d2d33'
  file: SportsIcon.sol
  line: 870
  has: _nonces[owner].increment();
  says: each permit uses up the holder's current nonce
  for:
  - what
- id: approve-twin
  source: '0xe519a01a5fab7432bbe25a1433d62041c20d2d33'
  file: SportsIcon.sol
  lines:
  - 444
  - 445
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the same allowance for the calling holder without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0xe519a01a5fab7432bbe25a1433d62041c20d2d33'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: no-1271
  bytecode: '0xe519a01a5fab7432bbe25a1433d62041c20d2d33'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0xe519a01a5fab7432bbe25a1433d62041c20d2d33'
  has: 20c13b0b
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: no-pause
  selector: '0xe519a01a5fab7432bbe25a1433d62041c20d2d33'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - what
- id: no-owner
  selector: '0xe519a01a5fab7432bbe25a1433d62041c20d2d33'
  fn: owner()
  absent: true
  says: the code has no owner role
  for:
  - what
- id: supply
  call: '0xe519a01a5fab7432bbe25a1433d62041c20d2d33'
  fn: totalSupply()(uint256)
  args: []
  is: 30000000000000000000000000
  says: the token has a supply at its own address, so the address is in use
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e519a01a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): SportsIcon permit stops for holders whose
    accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (SportsIcon.sol:805-872) requires ecrecover signer == owner (lines 868, 949) and approve (444-447) sets the same allowance directly; no 1271, pause or owner in source or code"
  claims: "8a4c130757f1b4f156925a4188542048459834f1bec58adad1470d5133a57f53"
related: []
---

## What happens

SportsIcon is an ERC-20 token whose permit sets an allowance from the holder's ECDSA signature. Permit has no pause or owner switch and is live. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0xe519a01a5fab7432bbe25a1433d62041c20d2d33#code) recovers the signer with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xe519a01a5fab7432bbe25a1433d62041c20d2d33#code) sets the same allowance for the calling holder, with no signature.

## Reviewer notes

### Mechanism

permit (SportsIcon.sol, lines 805-872) requires block.timestamp <= deadline, hashes the EIP-712 Permit struct with the holder's current nonce, recovers the signer through _recover (lines 922-953: low-s and v checks, then ecrecover, nonzero result), requires signer == owner (the holder named in the call), increments the holder's nonce and calls _approve(owner, spender, amount). approve (lines 444-447) calls the same _approve for msg.sender. The code has no ERC-1271 path, no pause and no owner role; _mint runs only in the constructor (line 681).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: none in the source, and neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a pause, owner or upgrade switch on permit: none in the source; paused() and owner() are not in the runtime code.
- Ruled out: an unused implementation: the token is deployed with a constructor and has a supply at its own address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
