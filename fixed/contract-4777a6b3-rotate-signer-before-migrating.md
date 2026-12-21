---
id: contract-4777a6b3-rotate-signer-before-migrating
format: 2
title: Swap router refuses its quote signer if that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the trusted signer's account takes real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4777a6b3a9a889abfd4c7666bdd2a7ab633293be'
  code: decompiled
  code_url: code/0x98ba0cd2ebc1a0c9c165bcfca51f02a23aee4e358fae04de96550d25e55ff739.sol
  copies: 1
  admin: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 95828
impact: liveness
action: Add a new signer with setSigner and remove the old one before the trusted signer's account takes real code.
evidence_level: bytecode
checks:
- id: domain
  call: '0x4777a6b3a9a889abfd4c7666bdd2a7ab633293be'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Native Router
  - '1'
  - 1
  - '0x4777a6b3a9a889abfd4c7666bdd2a7ab633293be'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the router's EIP-712 signing domain is named Native Router
  for:
  - what
- id: recover
  bytecode: '0x4777a6b3a9a889abfd4c7666bdd2a7ab633293be'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code staticcalls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: match
  bytecode: '0x4777a6b3a9a889abfd4c7666bdd2a7ab633293be'
  has: 6006602052604090205490915060ff16610777576040517f8baa579f
  says: the recovered address is looked up in the signer mapping (slot 6) and the call reverts with InvalidSignature
    when it is not marked
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x4777a6b3a9a889abfd4c7666bdd2a7ab633293be'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: signer
  call: '0x4777a6b3a9a889abfd4c7666bdd2a7ab633293be'
  fn: signers(address)(bool)
  args:
  - '0xa3bd3dfa76e5e58e47e45bca54c2cc2fc27d4a83'
  is: true
  says: the signer recovered in real transactions is listed
  for:
  - what
- id: signereoa
  code: '0xa3bd3dfa76e5e58e47e45bca54c2cc2fc27d4a83'
  is: empty
  says: that signer is a plain account with no code
  for:
  - what
- id: setsigsel
  selector: '0x4777a6b3a9a889abfd4c7666bdd2a7ab633293be'
  fn: setSigner(address,bool)
  says: the router has setSigner
  for:
  - action
  - evidence-2
- id: setsig
  bytecode: '0x4777a6b3a9a889abfd4c7666bdd2a7ab633293be'
  has: 6006602090815260409182902080547f
  says: setSigner writes the flag of the given address into the signer mapping (slot 6)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  call: '0x4777a6b3a9a889abfd4c7666bdd2a7ab633293be'
  fn: setSigner(address,bool)()
  args:
  - '0xa3bd3dfa76e5e58e47e45bca54c2cc2fc27d4a83'
  - false
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone but the owner is refused
  for:
  - evidence-2
  - justification
- id: ownerok
  call: '0x4777a6b3a9a889abfd4c7666bdd2a7ab633293be'
  data: '0x31cb6105000000000000000000000000a3bd3dfa76e5e58e47e45bca54c2cc2fc27d4a830000000000000000000000000000000000000000000000000000000000000000'
  from: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  is: 0x
  says: the owner can call setSigner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x4777a6b3a9a889abfd4c7666bdd2a7ab633293be'
  fn: owner()(address)
  is: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: safe
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 signatures
  for:
  - evidence-2
  - what
- id: safeowners
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getOwners()(address[])
  is:
  - '0x3f1dc467a002504030c0402e1b544a447be9d1e1'
  - '0x6044eef7179034319e2c8636ea885b37cbfa9aba'
  - '0xb3e1859e64a0001f7812017652f7ca0087398621'
  - '0x861c373ea4e04b1736e2aeadf68cd42fc0af28ee'
  - '0x011c99220db1b61d535e4615710cacf158f9911f'
  says: the Safe has 5 owners
  for:
  - evidence-2
  - what
- id: paused
  call: '0x4777a6b3a9a889abfd4c7666bdd2a7ab633293be'
  fn: paused()(bool)
  is: false
  says: the router is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4777a6b3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An unverified swap router (signing domain Native Router) that accepts a signed quote only if ECDSA
    recovers an address in its signer list, with no ERC-1271 path; its owner, a 3-of-5 Safe, replaces signers with
    setSigner. Kept as an INFORMATIONAL PQ-17 migration notice on bytecode evidence, a candidate; the one signer
    in use has no code, and the family''s replay passes under EIP-8151 alone. Project left empty: a domain name
    is not a team source. The refuter agreed; no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: all claims settled by ok node checks: precompile recover, signers slot-6 gate reverting InvalidSignature, no 1271, owner-only setSigner on a live 3-of-5 Safe, signer a codeless EOA"
  claims: "2887333a9182273cc52cb8a4bf7a503c7d66e2b86c14fc9006e2b399791cd714"
related: []
---

## What happens

This swap router (signing domain Native Router) accepts a signed quote only if its ECDSA signature recovers to a listed signer. If its one signer in use moves to real code, quotes fail until the owner, a 3-of-5 Safe, sets a new signer. An EIP-7702 delegation keeps working.

## Evidence

- The router's [bytecode](https://etherscan.io/address/0x4777a6b3a9a889abfd4c7666bdd2a7ab633293be#code) recovers the signer with ECDSA and reverts unless its signer list marks that address.
- Only the [owner](https://etherscan.io/address/0x83fc28e6962e41e38f7854308eff827e3f6b906b), a 3-of-5 Safe, can call setSigner to add or remove a signer.

## Reviewer notes

### Mechanism

Unverified code. A signed swap hashes the quote (EIP-712), calls ECDSA tryRecover, which staticcalls precompile 1 forwarding all gas (offset 0x35fe), then loads signers[recovered] from mapping slot 6 and reverts with InvalidSignature (0x8baa579f) when it is false (offset 0x22e2). No ERC-1271 selector is in the code, so a signer with real code has no other way to sign. setSigner(address,bool) (0x31cb6105) is owner-only and writes the same mapping slot 6 (offset 0x5c5). The owner is a Safe 1.3.0 proxy with threshold 3; it can rotate the signer at any time. The router is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code.
- Ruled out: a break with nobody migrating: the family's replay of 0xc42615e3d088577c930e00b61102cea199b9d910377c361944b66930047d13af succeeds under EIP-8151 alone, and the recovery forwards all gas, so no fixed gas amount is involved.
- Ruled out: dormancy: paused() is false, the signer 0xa3bd...4d83 is listed at the block, and the dossier shows 22,104 recoveries of it in the two-week window.
- Ruled out: the signer already holding code: it is empty (no code, no delegation) at the block.
- Ruled out: a proxy or copies: the address is not a proxy and the dossier lists no other copy of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
