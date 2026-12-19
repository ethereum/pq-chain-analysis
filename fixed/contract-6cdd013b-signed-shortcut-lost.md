---
id: contract-6cdd013b-signed-shortcut-lost
format: 2
title: MyToken holders whose accounts take real code lose permit; approve stays
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for holders with real code; approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cdd013b29d069b910acb0612a1502cd5821b4e1'
  code: bytecode
  code_url: https://etherscan.io/address/0x6cdd013b29d069b910acb0612a1502cd5821b4e1#code
  copies: 1
  admin: '0x3508ea586df69ffc91bcf6a32751a99a7d7993c3'
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x6cdd013b29d069b910acb0612a1502cd5821b4e1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: typehash
  bytecode: '0x6cdd013b29d069b910acb0612a1502cd5821b4e1'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard EIP-2612 Permit struct
  for:
  - what
- id: permit-signer
  call: '0x6cdd013b29d069b910acb0612a1502cd5821b4e1'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e460000000000000000000000008001123547dc30ebdc5fbce5ad308a126fd6cc76000000000000000000000000000000000000000000000000000000000000dead'
  says: permit recovers the signer with ECDSA and reverts with ERC2612InvalidSigner when it is not the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x6cdd013b29d069b910acb0612a1502cd5821b4e1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '5'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a holder can set an allowance by a direct call without a signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x6cdd013b29d069b910acb0612a1502cd5821b4e1'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: supply
  call: '0x6cdd013b29d069b910acb0612a1502cd5821b4e1'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: owner
  call: '0x6cdd013b29d069b910acb0612a1502cd5821b4e1'
  fn: owner()(address)
  is: '0x3508ea586df69ffc91bcf6a32751a99a7d7993c3'
  says: the owner is this address
  for:
  - whose
- id: owner-only
  call: '0x6cdd013b29d069b910acb0612a1502cd5821b4e1'
  fn: withdrawToken(address,uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can withdraw the USDC the contract holds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6cdd013b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified MyToken: EIP-2612 permit checks ECDSA against the holder (ERC2612InvalidSigner), no
    ERC-1271; approve stays open; total supply 0, no mint. PQ-19, INFORMATIONAL (re-rated from LOW), candidate on
    bytecode; whose = operator (owner-only withdraw of 4 USDC). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts with ERC2612InvalidSigner(recovered, owner) on a bad signature (permit-signer), approve works by direct call, no 1271 selector, totalSupply 0: all match the node"
  claims: "b1135863151ede601ae95d1c5df5c20e2d5ca535ca1a80e13098e44ddfa9b421"
related: []
---

## What happens

This token lets a holder approve a spender by a permit signed with ECDSA, checked against the holder's address, or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No tokens exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x6cdd013b29d069b910acb0612a1502cd5821b4e1#code) reverts unless the ECDSA signer equals the holder; the code has no ERC-1271 check.

## Reviewer notes

### Mechanism

Unverified bytecode (solc 0.8.34) with the OpenZeppelin 5 ERC20Permit layout. permit (selector 0xd505accf) reverts with ERC2612ExpiredSignature after the deadline, hashes the EIP-2612 Permit struct (typehash 0x6e71edae...), recovers the signer through the ecrecover precompile and reverts with ERC2612InvalidSigner(recovered, owner) unless it equals the owner argument, then sets the allowance. approve sets the same allowance by a direct call. A call with a bad signature reverts with ERC2612InvalidSigner naming the recovered address and the holder. totalSupply is 0 at the block. The contract also has owner-only withdraw functions (Ownable string revert) and an owner-only function that approves USDC to another contract and calls a third one; neither recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the final ERC-1271 selector 0x1626ba7e is not pushed anywhere in the code.
- Ruled out: a rated issue: the recovery forwards all gas (GAS before STATICCALL), so no fixed gas amount; no other party holds a signature that the contract checks later.
- Ruled out: the second STATICCALL in the code is a token balance read in the owner's withdraw path, and the DELEGATECALL byte sits in the compiler metadata, not in executable code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
