---
id: velodelegator-98ad9b32-signed-shortcut-lost
format: 2
title: Signed vote delegation stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A signature from an account with real code no longer recovers; the holder's own delegate call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98ad9b32dd10f8d8486927d846d4df8baf39abe2'
  name: VELODelegator
  code: verified
  code_url: https://etherscan.io/address/0x98ad9b32dd10f8d8486927d846d4df8baf39abe2#code
  copies: 2
  family: 8c0c19230d34dad982bab23161c3925f
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Delegate with a direct delegate call from the holder's own address before moving the account to real code.
evidence_level: onchain
checks:
- id: decl
  source: '0x98ad9b32dd10f8d8486927d846d4df8baf39abe2'
  file: contracts/token/VELODelegator.sol
  line: 6
  has: contract VELODelegator is
  says: the contract's declaration line
  for:
  - notes
- id: recover
  source: '0x98ad9b32dd10f8d8486927d846d4df8baf39abe2'
  file: contracts/token/VELOGovernance.sol
  lines:
  - 80
  - 84
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig takes the signer only from ecrecover, then checks its nonce and delegates for it
  for:
  - evidence-1
  - justification
  - what
- id: invalidsig
  source: '0x98ad9b32dd10f8d8486927d846d4df8baf39abe2'
  file: contracts/token/VELOGovernance.sol
  line: 81
  has: 'require(signatory != address(0), "VELO::delegateBySig: invalid signature");'
  says: a zero recovered address reverts with invalid signature
  for:
  - justification
  - what
- id: directsrc
  source: '0x98ad9b32dd10f8d8486927d846d4df8baf39abe2'
  file: contracts/token/VELOGovernance.sol
  lines:
  - 31
  - 33
  has: return _delegate(msg.sender, delegatee);
  says: delegate acts for the caller with no signature
  for:
  - action
  - justification
  - what
- id: sigok
  call: '0x98ad9b32dd10f8d8486927d846d4df8baf39abe2'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b522e3054f9552d7d167fe3f68e0c3462ed940e537018dfaf4cdee3d050eb3dfb30f9a3fe9f9fc112a5eb3b8a31c7fbc698f9f0314d66c9c6a7e31c68e756ed5f'
  is: 0x
  says: a valid signature from a throwaway key is accepted and the call succeeds
  for:
  - what
- id: signonce
  call: '0x98ad9b32dd10f8d8486927d846d4df8baf39abe2'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b522e3054f9552d7d167fe3f68e0c3462ed940e537018dfaf4cdee3d050eb3dfb30f9a3fe9f9fc112a5eb3b8a31c7fbc698f9f0314d66c9c6a7e31c68e756ed5f'
  reverts_with: 'VELO::delegateBySig: invalid nonce'
  says: the same signature with a wrong nonce reverts with the nonce message of the source
  for:
  - notes
- id: sigbad
  call: '0x98ad9b32dd10f8d8486927d846d4df8baf39abe2'
  data: '0xc3cda5200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000522e3054f9552d7d167fe3f68e0c3462ed940e537018dfaf4cdee3d050eb3dfb30f9a3fe9f9fc112a5eb3b8a31c7fbc698f9f0314d66c9c6a7e31c68e756ed5f'
  reverts_with: 'VELO::delegateBySig: invalid signature'
  says: a bad signature reverts with the invalid signature message of the source
  for:
  - what
- id: directok
  call: '0x98ad9b32dd10f8d8486927d846d4df8baf39abe2'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: a direct delegate call from an address succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x98ad9b32dd10f8d8486927d846d4df8baf39abe2'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: scaling
  call: '0x98ad9b32dd10f8d8486927d846d4df8baf39abe2'
  fn: velosScalingFactor()(uint256)
  is: 0
  says: the scaling factor reads 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x98ad9b32, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: Upgradeable should not read ''not established'': gov (a contract) can call _setImplementation,
    and the implementation sits at slot 0x10, not an EIP-1967 slot'
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works. The first refuter objected only to the header''s upgradeable field (the delegator''s
    governor can set a new implementation at a non-standard slot), which is the tool''s fact, not a claim of the
    card.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig takes the signer only from ecrecover (VELOGovernance.sol:80-84) while delegate(msg.sender) needs no signature (31-33); sigok, sigbad and directok ran on the node."
  claims: "0bd4ee1d090a001a166eb1b485339a21ad0a7942fc82f77615a09c8d04d495e2"
related: []
---

## What happens

A holder delegates votes by signing for delegateBySig or by calling delegate directly. delegateBySig takes the signer only from ecrecover, so a signer whose account takes real code gets the invalid signature revert. Total supply and the scaling factor both read 0.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x98ad9b32dd10f8d8486927d846d4df8baf39abe2#code) recovers the signer with ecrecover and nothing else.

## Reviewer notes

### Mechanism

recover: the signer comes only from ecrecover. sigok and signonce: the running code accepts a valid signature and reverts with the source's messages. directsrc, directok: delegate needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch: recover shows the signer is only the recovered address, with no other address to ask.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
