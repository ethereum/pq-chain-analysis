---
id: contract-a5fef013-rotate-signer-before-migrating
format: 2
title: Multisig owners must replace their keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; two owners can first replace the owner set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  code: bytecode
  code_url: https://etherscan.io/address/0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8#code
  copies: 19
  family: d233af790d818cb4afc55cb73bd6576a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace an owner's key through the owner-change call, signed by two owners, before that owner moves its
  account to real code.
evidence_level: bytecode
checks:
- id: threshold
  call: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  fn: threshold()(uint256)
  is: '2'
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner0
  call: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  fn: owners(uint256)(address)
  args:
  - '0'
  is: '0x1d6A7EFD6eBbB36AD78069c3c40BCCe1B7D422d3'
  says: first owner
  for:
  - what
- id: owner1
  call: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  fn: owners(uint256)(address)
  args:
  - '1'
  is: '0xe7bb039f01cBaEb8cB790864D12e408b22980d74'
  says: second owner
  for:
  - what
- id: owner2
  call: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  fn: owners(uint256)(address)
  args:
  - '2'
  is: '0x19667f023f5D0e7B991326fe17E1e7777E47B755'
  says: third owner
  for:
  - what
- id: owner3
  call: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  fn: owners(uint256)(address)
  args:
  - '3'
  reverts: true
  says: there is no fourth owner
  for:
  - what
- id: nonce
  call: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  fn: nonce()(uint256)
  is: '0'
  says: no signed call or owner change has ever succeeded
  for:
  - what
- id: nonce-inc
  bytecode: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  has: 5b60008054600101815560
  says: the call function increments the nonce in slot 0 before forwarding
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: sigcount
  bytecode: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  has: 5b600354815110156102ad57
  says: the check reverts unless the number of signatures reaches the threshold in slot 3
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  has: 5b60018682858560405160
  says: each signature is recovered through precompile 1 (ecrecover)
  for:
  - evidence-1
  - justification
  - what
- id: recover-gas
  bytecode: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  has: 80840390855afa15
  says: the recovery STATICCALL passes all remaining gas
  for:
  - justification
- id: isowner
  bytecode: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  has: 5b6001600160a01b03811660009081526002602052604090205490915060ff1661032b57
  says: the recovered address must have its isOwner flag (mapping slot 2) set, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: exec-sel
  bytecode: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  has: 639beabdea
  says: the signed call function is dispatched
  for:
  - what
- id: rotate-sel
  bytecode: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  has: 80631113c9a01461009057
  says: selector 0x1113c9a0 (address[],uint256,bytes[]) is dispatched to the owner-change function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate
  bytecode: '0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8'
  has: 5b60008054600101905561019684610366565b50506003555056
  says: after the signature check, the owner-change function increments the nonce, rewrites the owners and stores
    the new threshold in slot 3
  for:
  - action
  - evidence-2
  - justification
  - what
- id: o0code
  code: '0x1d6a7efd6ebbb36ad78069c3c40bcce1b7d422d3'
  is: empty
  says: the first owner has no code
  for:
  - justification
- id: o1code
  code: '0xe7bb039f01cbaeb8cb790864d12e408b22980d74'
  is: empty
  says: the second owner has no code
  for:
  - justification
- id: o2code
  code: '0x19667f023f5d0e7b991326fe17e1e7777e47b755'
  is: empty
  says: the third owner has no code
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-a5fef013, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To rotate-signer-before-migrating, INFORMATIONAL PQ-17: two owners can sign a call (0x1113c9a0)
    that replaces the owner set, so the signers are not fixed. Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at the block: 2-of-3 owners via ecrecover only, 0x1113c9a0 rewrites owners and threshold; bytecode has no CALLER or ERC-1271 path, so owners can rotate first"
  claims: "0c4e78d49528b2d332145197f7db4c4fcd415b14812066e9cedb55be9e2674cd"
related: []
---

## What happens

This 2-of-3 multisig runs a call, or replaces its owners, only when two owners sign with ECDSA; the caller does not count. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds no ETH and has never run a call.

## Evidence

- The [contract's code](https://etherscan.io/address/0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8#code) recovers each signature with ECDSA and requires a listed owner, two in all.
- Its [owner-change call](https://etherscan.io/address/0xa5fef01330c965f6c7cf1e624ab8a7f3310235e8#code) rewrites the owner list and threshold after the same signature check.

## Reviewer notes

### Mechanism

Unverified Solidity 0.5.13 multisig. Selector 0x9beabdea(address,uint256,bytes,bytes[]) hashes 0x19, 0x00, the wallet address, the nonce and the call, checks the signatures at 0x28a, increments the nonce (slot 0) and forwards the call with all gas. Selector 0x1113c9a0(address[],uint256,bytes[]) requires the new threshold to be at most the new owner count, hashes the same way, runs the same check, increments the nonce, clears the isOwner flags (mapping slot 2), writes the new owners array (slot 1) and stores the threshold (slot 3). The check requires at least threshold signatures, prefixes the hash with the Ethereum signed message header, recovers each 65-byte signature through the ecrecover precompile with all remaining gas, and requires each recovered address to be an owner and strictly above the previous one. No path lets an owner act by calling directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: a fixed signer set (the row's old root issue): 0x1113c9a0 replaces the owners and the threshold after two owners sign (bytecode 0x184-0x19d).
- Ruled out: an ERC-1271 path for owners with code: the check only recovers with ecrecover and looks up the isOwner flag; there is no other call on that path.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes GAS (bytecode 0x512).
- Ruled out: a direct path: neither function reads the caller; both need two owner signatures.
- Ruled out: keys already with code: the three owners hold no code at the block, so all three can still sign; owner 0x1d6a...22d3 has never sent a transaction and is presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
