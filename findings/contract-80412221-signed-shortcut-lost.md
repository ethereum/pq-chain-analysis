---
id: contract-80412221-signed-shortcut-lost
format: 2
title: QBIQBI holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Signed permits and vote delegation stop for a holder with real code; approve and delegate by direct
  call still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80412221dc86e253ac602c5832514e386c9bcafd'
  code: bytecode
  code_url: https://etherscan.io/address/0x80412221dc86e253ac602c5832514e386c9bcafd#code
  proxy_of: '0x69ec2a992276807451557430c085e206c32f1ea1'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3bfcbed91ee2102d5da592480d4e80f087bff2b3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve and delegate by direct call, not by signature, before moving a holder account to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x80412221dc86e253ac602c5832514e386c9bcafd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x69ec2a992276807451557430c085e206c32f1ea1'
  says: the proxy runs implementation 0x69ec2a99
  for:
  - what
- id: token-name
  call: '0x80412221dc86e253ac602c5832514e386c9bcafd'
  fn: name()(string)
  is: QBIQBI
  says: the token's name is QBIQBI
  for:
  - what
- id: supply
  call: '0x80412221dc86e253ac602c5832514e386c9bcafd'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: 10,000 tokens exist, so the proxy is in use
  for:
  - notes
- id: sel-permit
  selector: '0x69ec2a992276807451557430c085e206c32f1ea1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - evidence-1
  - what
- id: sel-dbs
  selector: '0x69ec2a992276807451557430c085e206c32f1ea1'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has delegateBySig
  for:
  - evidence-2
  - what
- id: ecdsa-lib
  bytecode: '0x69ec2a992276807451557430c085e206c32f1ea1'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the implementation carries the ECDSA library''s ''ECDSA: invalid signature'' revert'
  for:
  - evidence-1
- id: permit-recover
  call: '0x80412221dc86e253ac602c5832514e386c9bcafd'
  data: '0xd505accf0000000000000000000000003bfcbed91ee2102d5da592480d4e80f087bff2b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit signed by someone else passes every guard and is refused where the recovered address is compared
    with the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-deadline
  call: '0x80412221dc86e253ac602c5832514e386c9bcafd'
  data: '0xd505accf0000000000000000000000003bfcbed91ee2102d5da592480d4e80f087bff2b3000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: expired deadline'
  says: permit checks its deadline before the signature
  for:
  - notes
- id: dbs-recover
  call: '0x80412221dc86e253ac602c5832514e386c9bcafd'
  data: '0xc3cda5200000000000000000000000003bfcbed91ee2102d5da592480d4e80f087bff2b30000000000000000000000000000000000000000000000000000000000000005ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Votes: invalid nonce'
  says: delegateBySig recovers a signer from the signature and checks that signer's nonce
  for:
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0x80412221dc86e253ac602c5832514e386c9bcafd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x3bfcbed91ee2102d5da592480d4e80f087bff2b3'
  is: true
  says: a holder approves a spender by calling approve directly
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  call: '0x80412221dc86e253ac602c5832514e386c9bcafd'
  data: '0x5c19a95c0000000000000000000000003bfcbed91ee2102d5da592480d4e80f087bff2b3'
  from: '0x3bfcbed91ee2102d5da592480d4e80f087bff2b3'
  is: ''
  says: a holder delegates its votes by calling delegate directly
  for:
  - action
  - evidence-3
  - justification
  - what
- id: paused
  call: '0x80412221dc86e253ac602c5832514e386c9bcafd'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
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
- who: r-80412221, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: QBIQBI proxy running unverified 0x69ec2a99: permit and delegateBySig ECDSA-only, approve
    and delegate open; candidate on bytecode evidence. PQ-19 INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: contract-80412221-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "b568ce0f4939195b6418efcf5e9decc01ac04ec90aea2e58388cdc60b3653e67"
related: []
---

## What happens

The QBIQBI token lets a holder approve a spender or delegate votes with an ECDSA signature, and it is not paused. A holder whose account takes real code, not an EIP-7702 delegation, can no longer sign these; approve and delegate called directly still work.

## Evidence

- [permit](https://etherscan.io/address/0x69ec2a992276807451557430c085e206c32f1ea1#code) recovers the signer with ECDSA and refuses a signature from anyone but the holder.
- [delegateBySig](https://etherscan.io/address/0x69ec2a992276807451557430c085e206c32f1ea1#code) recovers the signer and checks its nonce before delegating.
- Calling [approve and delegate](https://etherscan.io/address/0x69ec2a992276807451557430c085e206c32f1ea1#code) directly from a holder's own account succeeds without a signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot names 0x69ec2a99 (unverified). The implementation's selectors and revert strings are those of an upgradeable ERC-20 with permit, votes, snapshot, flash mint, pause and UUPS. permit(owner,spender,value,deadline,v,r,s) first checks the deadline ('ERC20Permit: expired deadline'), then recovers the signer through the ECDSA library ('ECDSA: invalid signature' strings) and requires it to equal owner ('ERC20Permit: invalid signature'). delegateBySig recovers the signer, checks the expiry and requires the signer's nonce ('ERC20Votes: invalid nonce'). Neither asks a signer with code through ERC-1271. An attempt with a valid curve point as signature for the owner reaches the comparison and reverts with 'invalid signature', so no pause or other guard stops the path at the block; paused() is false. approve and delegate called from the holder succeed, so the same acts stay open by a direct call. Both STATICCALLs in the code forward all gas, so no fixed gas amount breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: the implementation carries no ERC-1271 revert string and permit reverts on a recovered address different from the owner.
- Ruled out: a fixed gas amount: both STATICCALLs in the implementation take GAS as their gas argument, so the recovery gets all remaining gas.
- Ruled out: a closed path: paused() is false and a permit attempt reaches the signature comparison at the block.
- Ruled out: the implementation 0x69ec2a99 alone: removed in another row as never initialized; this proxy is where the code is in use (totalSupply 1e22).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
