---
id: permittoken-029f3490-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only after a holder moves its own account to real code; approve still sets the same
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x029f34900ce877c708434960db988d9b2f4a98a0'
  name: PermitToken
  code: verified
  code_url: https://etherscan.io/address/0x029f34900ce877c708434960db988d9b2f4a98a0#code
  copies: 2
  family: a2b247f88b001f99d34b6f697e409f3f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve instead of permit for any holder account that moves to real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: permit-fn
  source: '0x029f34900ce877c708434960db988d9b2f4a98a0'
  file: PermitToken.sol
  line: 134
  has: function permit(
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: deadline
  source: '0x029f34900ce877c708434960db988d9b2f4a98a0'
  file: PermitToken.sol
  line: 144
  has: 'require(block.timestamp <= deadline, "Permit: expired deadline");'
  says: the only time guard is the deadline the signer chooses
  for:
  - what
- id: recover
  source: '0x029f34900ce877c708434960db988d9b2f4a98a0'
  file: PermitToken.sol
  line: 163
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare-owner
  source: '0x029f34900ce877c708434960db988d9b2f4a98a0'
  file: PermitToken.sol
  line: 165
  has: 'require(recoveredAddress == owner, "Permit: unauthorized");'
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x029f34900ce877c708434960db988d9b2f4a98a0'
  file: PermitToken.sol
  lines:
  - 96
  - 100
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x029f34900ce877c708434960db988d9b2f4a98a0'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x029f34900ce877c708434960db988d9b2f4a98a0'
  has: 0b135d3f
  absent: true
  says: nor the shifted form some compilers emit
  for:
  - evidence-1
  - what
- id: no-owner
  selector: '0x029f34900ce877c708434960db988d9b2f4a98a0'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-pause
  selector: '0x029f34900ce877c708434960db988d9b2f4a98a0'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - what
- id: code
  code: '0x029f34900ce877c708434960db988d9b2f4a98a0'
  is: contract
  says: the token's code is present at the block
  for:
  - what
- id: supply
  call: '0x029f34900ce877c708434960db988d9b2f4a98a0'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000'
  says: 1,000,000 tokens exist at this address for permit to approve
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
- who: r-029f3490, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token set up at its own address (1,000,000 supply), permit checked by ecrecover against the holder,
    approve as the direct twin, no owner or pause, so permit is live. PQ-19 migration notice, INFORMATIONAL (was
    LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and must equal the owner (163-165), approve direct (96-100); no owner or pause; supply 1,000,000, so live"
  claims: "c0385f35346b66ac263aeec6b54bc193e44328eebfa7e4d0f1eadf932cd73258"
related: []
---

## What happens

This token lets a holder approve a spender directly or by a permit it checks with ECDSA against the holder. It has no owner and no pause, so permit is open at the block. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x029f34900ce877c708434960db988d9b2f4a98a0#code) recovers the signer with ecrecover and requires it to equal the holder; it never asks the holder's code.
- [approve](https://etherscan.io/address/0x029f34900ce877c708434960db988d9b2f4a98a0#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

permit (PermitToken.sol, lines 134-170) requires block.timestamp <= deadline (line 144), hashes the EIP-712 Permit struct with nonces[owner]++ (line 153), recovers the signer with ecrecover (line 163), requires it non-zero and equal to the owner argument (lines 164-165), then sets allowance[owner][spender] (line 168). approve (lines 96-100) sets allowance[msg.sender][spender] with no signature: the same act by a direct call. The only guards are the signer-chosen deadline and the per-holder nonce; there is no owner, admin, pause or cap. The contract has no other recovery.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit calls ecrecover only (line 163), and the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a stored or fixed signer (PQ-17): the recovered address is compared with the owner argument (line 165), and approve gives that owner a direct twin, so PQ-19.
- Ruled out: a dormant or closed path: no owner() or paused() in the code; the deadline is per signature and the nonce per holder; the code is present at the block and the supply is non-zero.
- Ruled out: a proxy or unused implementation: the constructor mints the supply at this address (lines 62-70), so this address is the token itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
