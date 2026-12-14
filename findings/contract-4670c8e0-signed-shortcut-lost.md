---
id: contract-4670c8e0-signed-shortcut-lost
format: 2
title: BOND holders moving to real code lose permit and delegateBySig
status: candidate
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: approve and delegate stay open by a direct call, so nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4670c8e0e7d845f274977ff663c79c81ffe41290'
  code: bytecode
  code_url: https://etherscan.io/address/0x4670c8e0e7d845f274977ff663c79c81ffe41290#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Tell holders whose accounts take real code to call approve and delegate directly; permit and delegateBySig
  stop working for them.
evidence_level: bytecode
checks:
- id: name
  call: '0x4670c8e0e7d845f274977ff663c79c81ffe41290'
  fn: symbol()(string)
  is: BOND
  says: the token's symbol is BOND
  for:
  - what
- id: permit-signer
  call: '0x4670c8e0e7d845f274977ff663c79c81ffe41290'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e460000000000000000000000004ae8bd4fcd8969e6b529e534b90f91dd51df0e500000000000000000000000001111111111111111111111111111111111111111'
  says: permit recovers the signer with ECDSA and rejects it with ERC2612InvalidSigner(recovered, owner) when it
    is not the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-signer
  call: '0x4670c8e0e7d845f274977ff663c79c81ffe41290'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  - 99999999999
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x752d88c000000000000000000000000073e3372ac60444b9afbaabb183cc04684f11eebb'
  says: delegateBySig recovers the signer with ECDSA and checks that recovered address's nonce, so it delegates
    for the signer
  for:
  - action
  - what
- id: approve-direct
  call: '0x4670c8e0e7d845f274977ff663c79c81ffe41290'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can approve by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-direct
  call: '0x4670c8e0e7d845f274977ff663c79c81ffe41290'
  data: '0x5c19a95c0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a holder can delegate its votes by a direct call to delegate(address)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: not-paused
  call: '0x4670c8e0e7d845f274977ff663c79c81ffe41290'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: gas-all
  bytecode: '0x4670c8e0e7d845f274977ff663c79c81ffe41290'
  has: 855afa
  says: the only STATICCALL forwards all remaining gas
  for:
  - notes
- id: no-1271
  bytecode: '0x4670c8e0e7d845f274977ff663c79c81ffe41290'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: no-1271-shifted
  bytecode: '0x4670c8e0e7d845f274977ff663c79c81ffe41290'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 magic value is not in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4670c8e0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BOND governance token (unverified, OpenZeppelin v5 pattern): permit and delegateBySig check ECDSA
    only, so a holder whose account takes real code loses them; direct approve and delegate still work, also while
    paused (tested with a state override). PQ-19, INFORMATIONAL, a candidate on bytecode evidence. Kept; the refuter
    agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig revert with the recovered signer at the block; direct approve and delegate succeed, token not paused, no ERC-1271 bytes"
  claims: "60ca64c4dd73630531150c56ae545c22958fa3ac51e5c4c211b40bb2c193a069"
related: []
---

## What happens

The BOND governance token lets holders approve spending and delegate votes by an ECDSA signature (permit, delegateBySig) or by a direct call. A holder whose account takes real code loses the signed way; approve and delegate still work, and an EIP-7702 delegation keeps signing.

## Evidence

- [permit](https://etherscan.io/address/0x4670c8e0e7d845f274977ff663c79c81ffe41290#code) rejects a signature whose recovered address is not the owner; approve and delegate take direct calls.

## Reviewer notes

### Mechanism

The code is unverified; its selectors match an OpenZeppelin v5 ERC20 with Permit, Votes, Pausable, Burnable and AccessControl (eip712Domain answers name BOND's long name, version 1, chain 1). permit with a well-formed but wrong signature reverts with ERC2612InvalidSigner(recovered, owner), so the recovered address is compared with the owner named in the call. delegateBySig with a wrong nonce reverts with InvalidAccountNonce(recovered, nonce), so it acts for the recovered address. The code has one STATICCALL, given all remaining gas (GAS before STATICCALL), so the higher recovery price breaks nothing by itself. approve returns true and delegate succeeds as direct calls from an arbitrary holder at the block. The token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor its shifted form 0b135d3f is in the bytecode.
- Ruled out: a fixed gas amount for the recovery: the only STATICCALL is preceded by GAS, so all gas is forwarded.
- Ruled out: a pause blocking the direct path: paused() is false at the block, and the direct approve and delegate calls succeed.
- Ruled out: an upgrade path: the tool reads the contract as not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
