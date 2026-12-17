---
id: spin-ceaf025b-signed-shortcut-lost
format: 2
title: SPIN holders whose accounts take real code lose signed permits and delegations
status: confirmed
severity: INFORMATIONAL
justification: Only signed shortcuts stop; approve and delegate by direct call still work for every holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xceaf025b9735e5ea109ff9e80e4686004c316010'
  name: Spin
  code: verified
  code_url: https://etherscan.io/address/0xceaf025b9735e5ea109ff9e80e4686004c316010#code
  copies: 4
  family: 00daa81b3034ff5b3a63a5dbf3f83c02
  upgradeable: 'no'
  admin: '0xf3fab5286dd09f8b806b3f9a88008bd78c089d08'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before moving an account to real code, plan to call approve and delegate directly instead of signing permits
  or delegations.
evidence_level: source
checks:
- id: permit
  source: '0xceaf025b9735e5ea109ff9e80e4686004c316010'
  file: Spin.sol
  lines:
  - 1980
  - 1983
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit approves only when the ECDSA-recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: delegatebysig
  source: '0xceaf025b9735e5ea109ff9e80e4686004c316010'
  file: Spin.sol
  lines:
  - 3633
  - 3641
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the ECDSA-recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xceaf025b9735e5ea109ff9e80e4686004c316010'
  file: Spin.sol
  line: 1399
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0xceaf025b9735e5ea109ff9e80e4686004c316010'
  file: Spin.sol
  lines:
  - 447
  - 449
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xceaf025b9735e5ea109ff9e80e4686004c316010'
  file: Spin.sol
  lines:
  - 3618
  - 3619
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0xceaf025b9735e5ea109ff9e80e4686004c316010'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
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
- who: r-ceaf025b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "dacbb916fef1043d2a945777a6d4d76c75df3c5b820524baf5389083ca087c81"
related: []
---

## What happens

The SPIN token lets a holder approve a spender with a signed permit and delegate votes with a signed message; both recover the signer with ECDSA. A holder whose account takes real code loses these signed paths; an EIP-7702 delegation keeps working, and approve and delegate by direct call stay open.

## Evidence

- [permit](https://etherscan.io/address/0xceaf025b9735e5ea109ff9e80e4686004c316010#code) requires the ECDSA-recovered signer to equal the owner, and delegateBySig delegates for the recovered signer.
- [approve and delegate](https://etherscan.io/address/0xceaf025b9735e5ea109ff9e80e4686004c316010#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (lines 1965-1984) checks the deadline, hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover (ecrecover at line 1399, all gas forwarded) and requires it to equal owner before _approve. delegateBySig (lines 3625-3642) checks the expiry, recovers the signer, consumes its nonce and delegates its votes. Neither asks a signer with code through ERC-1271. The direct paths approve (lines 447-451) and delegate (lines 3618-3620) act for msg.sender. No pause flag or role guards either path; the owner only controls snapshot(). Under EIP-8151 a holder whose account has real code gets no recovered address, so its permits and signed delegations fail, while the direct calls keep working. Nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: the bytecode has no isValidSignature selector (0x1626ba7e), and permit and delegateBySig call only ECDSA.recover.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin with all remaining gas (line 1399).
- Ruled out: a proxy or upgrade path: the EIP-1967 slot is empty; the owner (an EOA with nonce 9) can only take snapshots, which touch no signature.
- Ruled out: a rechecked signature: a permit or delegation acts at once; no other party holds a signature the contract checks later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
