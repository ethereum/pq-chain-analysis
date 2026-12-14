---
id: contract-09b3fe00-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit and delegateBySig
status: candidate
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses the signed path; approve and delegate stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09b3fe0081a04c12092502b2a20154068896728e'
  code: bytecode
  code_url: https://etherscan.io/address/0x09b3fe0081a04c12092502b2a20154068896728e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to use approve and delegate directly once their accounts take real code; permit and delegateBySig
  stop.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x09b3fe0081a04c12092502b2a20154068896728e'
  has: 5f6001888888886040515f815260200160405260405161228f9493929190613b45565b6020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-owner
  bytecode: '0x09b3fe0081a04c12092502b2a20154068896728e'
  has: 8973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610e7157808a6040517f4b800e
  says: permit reverts with ERC2612InvalidSigner unless the recovered address equals the owner
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: approve-direct
  bytecode: '0x09b3fe0081a04c12092502b2a20154068896728e'
  has: 6106c6818585610fd9
  says: approve calls the same approval routine (0x0fd9) that permit calls after its signature check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-sig
  bytecode: '0x09b3fe0081a04c12092502b2a20154068896728e'
  has: 610d30818761189b565b610d3a81886114df
  says: delegateBySig uses the recovered signer's nonce and delegates that signer's votes through routine 0x14df
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  bytecode: '0x09b3fe0081a04c12092502b2a20154068896728e'
  has: 61092881836114df
  says: delegate calls the same delegation routine (0x14df) for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x09b3fe0081a04c12092502b2a20154068896728e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: sel-permit
  selector: '0x09b3fe0081a04c12092502b2a20154068896728e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has permit
  for:
  - what
- id: sel-delegatebysig
  selector: '0x09b3fe0081a04c12092502b2a20154068896728e'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has delegateBySig
  for:
  - what
- id: sel-approve
  selector: '0x09b3fe0081a04c12092502b2a20154068896728e'
  fn: approve(address,uint256)
  says: the token has approve
  for:
  - what
- id: sel-delegate
  selector: '0x09b3fe0081a04c12092502b2a20154068896728e'
  fn: delegate(address)
  says: the token has delegate
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09b3fe00, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: permit and delegateBySig accept only the recovered owner
    and reach the same steps as approve and delegate for the caller; no ERC-1271 path. Re-rated from LOW to INFORMATIONAL
    (PQ-19), a migration notice; a candidate at bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig require the recovered signer (recover, permit-owner, delegate-sig) and share the direct paths' routines (approve-direct, delegate-direct); no ERC-1271 (no-1271)"
  claims: "3e1a8d7007998e916f6ff1e50f403da77f0a6694c724ab2da41c07dce615c1c5"
related: []
---

## What happens

This token lets a holder approve a spender by permit and delegate votes by delegateBySig, each checked with ECDSA. A holder whose account takes real code can no longer sign for either; an EIP-7702 delegation keeps working. The same acts stay open by calling approve and delegate directly.

## Evidence

- The [contract code](https://etherscan.io/address/0x09b3fe0081a04c12092502b2a20154068896728e#code) recovers the permit signer with ECDSA and requires it to equal the owner.
- In the [contract code](https://etherscan.io/address/0x09b3fe0081a04c12092502b2a20154068896728e#code), approve and delegate reach the same steps as permit and delegateBySig.

## Reviewer notes

### Mechanism

Unverified code, read from an opcode listing of the runtime code. The dispatcher sends permit (0xd505accf) to 0x0d43, delegateBySig (0xc3cda520) to 0x0c7e, approve (0x095ea7b3) to 0x06af and delegate (0x5c19a95c) to 0x0913. permit checks the deadline, hashes the EIP-2612 Permit typehash, recovers through the routine at 0x2230 (low-s bound, then STATICCALL to precompile 1 with all gas), reverts with ERC2612InvalidSigner (0x4b800e46) unless the recovered address equals owner, then calls the approval routine at 0x0fd9. approve calls the same routine with the caller. delegateBySig checks the expiry, hashes the Delegation typehash, recovers the signer, consumes its nonce (0x189b) and calls the delegation routine at 0x14df with the signer; delegate calls 0x14df with the caller. The layout matches OpenZeppelin 5 ERC20Permit and ERC20Votes. The pause flag guards the transfer hook (0x2828) and pause (0x171a); permit and approve share 0x0fd9 and delegateBySig and delegate share 0x14df, so a pause treats the signed and direct paths alike.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no 0x1626ba7e constant, and the opcode listing shows no CALL, only the one STATICCALL to the precompile.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL at 0x22a0 passes GAS, so the higher recovery price breaks nothing by itself.
- Ruled out: a re-checked signature another party relies on: permit and delegateBySig use the signature in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
