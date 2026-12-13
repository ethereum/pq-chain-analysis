---
id: contract-c71e2121-signed-shortcut-lost
format: 2
title: PrigozhINU holders with real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Holders keep approve and delegate by direct call, so nothing is locked; the signed shortcut stops.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  code: bytecode
  code_url: https://etherscan.io/address/0xc71e212160e0bc871b6853817d66925c28ce085b#code
  copies: 6
  family: 8155f65c05b5b1d5daf69af45c1194fa
  upgradeable: 'no'
  admin: '0x058be66b69e197a8a1c98bc2889713092b50add5'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve and delegate by direct call once their accounts take real code; permit and delegateBySig
  stop for them.
evidence_level: bytecode
checks:
- id: token-name
  call: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  fn: name()(string)
  is: PrigozhINU
  says: the token's name on chain is PrigozhINU
  for:
  - what
- id: sel-permit
  selector: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - action
  - evidence-1
  - what
- id: sel-dbs
  selector: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches delegateBySig
  for:
  - action
  - evidence-1
  - what
- id: permit-typehash
  bytecode: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-712 Permit type hash
  for:
  - evidence-1
  - what
- id: deleg-typehash
  bytecode: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  has: e48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf
  says: the code holds the EIP-712 Delegation type hash
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) by STATICCALL with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: permit-live
  call: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x058be66b69e197a8a1c98bc2889713092b50add5'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: with a future deadline, permit runs to its signature check and rejects a signature that does not recover
    to the owner
  for:
  - evidence-2
  - what
- id: dbs-live
  call: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x058be66b69e197a8a1c98bc2889713092b50add5'
  - 5
  - 99999999999
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Votes: invalid nonce'
  says: delegateBySig runs past its expiry guard, recovers a signer and checks that signer's nonce
  for:
  - evidence-2
  - what
- id: approve-direct
  call: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x058be66b69e197a8a1c98bc2889713092b50add5'
  is: true
  says: a holder approves by direct call without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  call: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  data: '0x5c19a95c000000000000000000000000058be66b69e197a8a1c98bc2889713092b50add5'
  from: '0x058be66b69e197a8a1c98bc2889713092b50add5'
  is: 0x
  says: a holder delegates by direct call (delegate(address)) without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  fn: owner()(address)
  is: '0x058be66b69e197a8a1c98bc2889713092b50add5'
  says: the owner at the block
  for:
  - what
  - whose
- id: owner-balance
  call: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x058be66b69e197a8a1c98bc2889713092b50add5'
  is: 15000000000000000000000000000
  says: the owner holds 1.5e28 units
  for:
  - what
  - whose
- id: supply
  call: '0xc71e212160e0bc871b6853817d66925c28ce085b'
  fn: totalSupply()(uint256)
  is: 15000000000000000000000000000
  says: the total supply is 1.5e28 units, all held by the owner
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c71e2121, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it, a candidate from bytecode. The PrigozhINU token 0xc71e2121 (OpenZeppelin
    4.9-style by selectors and revert strings) accepts permit and delegateBySig only on an ECDSA signature of the
    holder, with no ERC-1271 path, while approve and delegate work directly: PQ-19, INFORMATIONAL. Both signed paths
    run at the block (no pause). The owner, a code-less account, holds the whole supply, so whose is operator. The
    refuter agreed with no objections. No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig selectors, typehashes and the GAS-forwarding ecrecover STATICCALL are in the code; test calls reach both signature checks and approve/delegate succeed directly"
  claims: "ebef8dd645d8c2eb6aa3225deb9a1ff0fb6645a840dfd4fff8723b42976c3844"
related: []
---

## What happens

The PrigozhINU token lets a holder approve a spender or delegate votes by an ECDSA signature, or by a direct call. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. Both signed paths run at the block. The owner holds the whole supply.

## Evidence

- The [runtime code](https://etherscan.io/address/0xc71e212160e0bc871b6853817d66925c28ce085b#code) has permit, delegateBySig, their EIP-712 type hashes and one call to the recovery precompile, and no ERC-1271 check.
- Test calls to the [token](https://etherscan.io/address/0xc71e212160e0bc871b6853817d66925c28ce085b#readContract) reach the signature check of both functions; approve and delegate succeed by direct call.

## Reviewer notes

### Mechanism

Unverified code; read from the runtime bytecode. The selectors and revert strings match OpenZeppelin 4.9 ERC20Permit + ERC20Votes + Ownable (eip712Domain, CLOCK_MODE, 'ERC20Permit: invalid signature', 'ERC20Votes: invalid nonce'). permit hashes the Permit type (typehash 0x6e71edae...) and requires the recovered address to equal the owner argument, then sets the allowance. delegateBySig hashes the Delegation type (0xe4832905...), recovers the signer, checks its nonce, and moves the signer's votes. The only STATICCALL in the code is to precompile 1 with all remaining gas (PUSH1 1 ... GAS STATICCALL), so there is no fixed gas amount. With an invalid signature the permit call reverts 'ERC20Permit: invalid signature' and delegateBySig 'ERC20Votes: invalid nonce', which shows neither path is paused or closed at the block: their guards are the deadline/expiry and the nonce. approve and delegate remain open to a holder calling directly. The owner (EOA, nonce 8) holds all 1.5e28 units; the contract holds no value.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: ERC-1271 for holders with code: the selector isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: A pause or switch on the signed path: no pause()/paused() selector; the owner-only functions are transferOwnership and renounceOwnership; test calls reach the signature check at the block.
- Ruled out: A fixed gas amount (PQ-14): the precompile call forwards GAS.
- Ruled out: Other copies of this code (5 more by the study): not read here; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
