---
id: luckereumlaunchpad-ebd7a418-signed-shortcut-lost
format: 2
title: Holders of this token whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xebd7a4188e5910d0e717b64da51f3923f4085574'
  name: LuckereumLaunchpad
  code: bytecode
  code_url: https://etherscan.io/address/0xebd7a4188e5910d0e717b64da51f3923f4085574#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd53a2dc3864d91de18edb511c8a5de9e0583f91b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: bytecode
checks:
- id: code-here
  code: '0xebd7a4188e5910d0e717b64da51f3923f4085574'
  is: contract
  bytes: 4946
  says: the address runs its own 4,946 bytes of token code
  for:
  - notes
- id: permit-fn
  selector: '0xebd7a4188e5910d0e717b64da51f3923f4085574'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0xebd7a4188e5910d0e717b64da51f3923f4085574'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: permit-ok
  call: '0xebd7a4188e5910d0e717b64da51f3923f4085574'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xe53b3fB278097ffA98212eb244eA5e36f95ce7f6'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '28'
  - '0x48afb3235608d54bab76a89fbbef64b7ed62d3d4cc257167db08d4e3dadb318a'
  - '0x715fbf184407931cc8ccc18f86d8584c185c05e8213471b7f093a342252bdf50'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by the owner is accepted when a third party submits it
  for:
  - evidence-1
  - what
- id: permit-other-owner
  call: '0xebd7a4188e5910d0e717b64da51f3923f4085574'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '28'
  - '0x48afb3235608d54bab76a89fbbef64b7ed62d3d4cc257167db08d4e3dadb318a'
  - '0x715fbf184407931cc8ccc18f86d8584c185c05e8213471b7f093a342252bdf50'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x4b800e46'
  says: the same signature named under another owner is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xebd7a4188e5910d0e717b64da51f3923f4085574'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xebd7a4188e5910d0e717b64da51f3923f4085574'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xebd7a4188e5910d0e717b64da51f3923f4085574'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xebd7a4188e5910d0e717b64da51f3923f4085574'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token's supply at this block
  for:
  - notes
- id: name-call
  call: '0xebd7a4188e5910d0e717b64da51f3923f4085574'
  fn: name()(string)
  is: Luckereum Launchpad
  says: the token's on-chain name() is Luckereum Launchpad
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r2-ebd7a418, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A token with an EIP-2612 permit and a direct approve: a freshly signed permit is accepted from a
    third party and the same signature naming another owner reverts 0x4b800e46; approve writes the caller''s own
    allowance and returned true; the recovery forwards all gas and neither ERC-1271 selector is present. PQ-19,
    INFORMATIONAL: a holder whose account takes real code loses permit, approve keeps working. Correction by the
    reader before the refuter: the header now names the token LuckereumLaunchpad from its on-chain name() Luckereum
    Launchpad. The refuter (run by the reader after a sub-agent timeout) agreed.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code at 0xebd7a418 has the EIP-2612 permit and a direct approve; a fresh signature is accepted from a third party and the same one naming another owner reverts 0x4b800e46, approve returns true with no signature, neither ERC-1271 selector is present, the recovery forwards all gas, and name() returns Luckereum Launchpad. PQ-19 INFORMATIONAL with approve as the live alternative."
  claims: "92773c0d62d6c3744e6ed0a68efeaf950590a9c89773756094b767b41826fce5"
related: []
---

## What happens

The deployed code has an EIP-2612 permit and a direct approve. A permit signed by the owner is accepted when a third party submits it; the same signature naming another owner reverts. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xebd7a4188e5910d0e717b64da51f3923f4085574#code) accepts a signature only from the owner named in the call: a valid one succeeded and another owner's name was refused.
- [approve](https://etherscan.io/address/0xebd7a4188e5910d0e717b64da51f3923f4085574#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The deployed bytecode has the EIP-2612 permit entry point and a direct approve. A permit signed by a test key was accepted at block 26,438,999 when a third account submitted it, and the same signature naming another owner reverted with 0x4b800e46; approve from a third account returned true. The code holds neither isValidSignature selector, so the signed path is ECDSA only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount for the recovery: the scan records no constant gas for the recovery (ec_gas_const null).
- Ruled out: A stored signer compared with the recovered address: the same signature is refused when the call names another owner and accepted when it names the signer, so the comparison is with the owner argument.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: Another signed function: the code holds no delegateBySig, transferWithAuthorization or bytes-permit selector; the only signed entry point is this permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
