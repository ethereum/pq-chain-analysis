---
id: contract-2023c1c6-signed-shortcut-lost
format: 2
title: Vault share permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks by itself; a holder that moves to real code loses only the signed permit and can still
  approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2023c1c654de10831b0d750795d3345b97229f01'
  code: bytecode
  code_url: https://etherscan.io/address/0x2023c1c654de10831b0d750795d3345b97229f01#code
  proxy_of: '0xe5a4ed90b1053fa6bacaf4218ead6001bd55ced0'
  copies: 5
  family: 3d1c8c27644a9e59cafeb56b1c90b066
  upgradeable: 'yes'
  admin: '0xd6f5a1c1120f9cb1dd9757fb89fbff4e14cbf32d'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, once an account moves to real code.
evidence_level: bytecode
checks:
- id: permit-vrs
  call: '0x2023c1c654de10831b0d750795d3345b97229f01'
  data: '0xd505accf0000000000000000000000008510d741d62115c67e481bfdb3d3fab6d02bfdf4000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c19dc01ef9763c52238d09b3913d7747d8fbd2bc30fd5a2cfc087e6dee22f128f5fe2d2a2e9ae170d5f5d81e4a2289320bd4592c38343f23c82bd472f9a1e4c02'
  is: 0x
  says: a permit signed with ECDSA by a fresh key for its own address is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-bytes
  call: '0x2023c1c654de10831b0d750795d3345b97229f01'
  data: '0x9fd5a6cf0000000000000000000000008510d741d62115c67e481bfdb3d3fab6d02bfdf4000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004119dc01ef9763c52238d09b3913d7747d8fbd2bc30fd5a2cfc087e6dee22f128f5fe2d2a2e9ae170d5f5d81e4a2289320bd4592c38343f23c82bd472f9a1e4c021c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the bytes-signature permit accepts the same ECDSA signature
  for:
  - what
- id: permit-wrong
  call: '0x2023c1c654de10831b0d750795d3345b97229f01'
  fn: permit(address,address,uint256,uint256,bytes)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '0x000000000000000000000000000000000000dead'
  - 1000
  - 99999999999
  - '0x19dc01ef9763c52238d09b3913d7747d8fbd2bc30fd5a2cfc087e6dee22f128f5fe2d2a2e9ae170d5f5d81e4a2289320bd4592c38343f23c82bd472f9a1e4c021c'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a signature that does not recover to the named owner is refused
  for:
  - evidence-1
  - what
- id: revert-text
  bytecode: '0xe5a4ed90b1053fa6bacaf4218ead6001bd55ced0'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: the implementation carries the ERC20Permit invalid-signature revert
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xe5a4ed90b1053fa6bacaf4218ead6001bd55ced0'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: approve
  call: '0x2023c1c654de10831b0d750795d3345b97229f01'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1000
  from: '0x8510d741d62115c67e481bfdb3d3fab6d02bfdf4'
  is: true
  says: an owner can set the allowance by calling approve directly
  for:
  - action
  - justification
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2023c1c654de10831b0d750795d3345b97229f01'
  is: 1100000
  says: the vault holds 1.1 USDT
  for:
  - evidence-3
- id: supply
  call: '0x2023c1c654de10831b0d750795d3345b97229f01'
  fn: totalSupply()(uint256)
  is: 1100000
  says: 1.1 shares exist
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2023c1c6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An unverified test USDT vault (EIP-1967 proxy) whose share permit accepts only an ECDSA signature
    checked against the owner, with no ERC-1271 path; approve still works directly. Kept as an INFORMATIONAL PQ-19
    migration notice on bytecode evidence (on-chain permit simulations and selector checks), so it stays a candidate.
    Whose funds stays empty: who holds the 1.1 shares needs logs. The refuter agreed; no correction. The row stands
    for 5 addresses running this code.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: Every claim settled by node checks: permit recovers to the named owner and reverts otherwise, no ERC-1271 selector, direct approve returns true \u2014 PQ-19 permit-beside-approve fits."
  claims: "26eb93e5aa008c6eb072e00ae9dc45b6acf4b89752b936dc8a7defd24a578a36"
related: []
---

## What happens

This test USDT vault lets share holders approve a spender by a permit signed with ECDSA and checked against the owner, or by calling approve directly. A holder whose account takes real code loses the signed permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- The [vault code](https://etherscan.io/address/0xe5a4ed90b1053fa6bacaf4218ead6001bd55ced0#code) accepts a permit signed by the owner's key and reverts with "ERC20Permit: invalid signature" when the signer is not the owner.
- The [vault code](https://etherscan.io/address/0xe5a4ed90b1053fa6bacaf4218ead6001bd55ced0#code) has no ERC-1271 check, so an owner whose account has real code cannot sign a permit.
- The [vault](https://etherscan.io/address/0x2023c1c654de10831b0d750795d3345b97229f01) holds 1.1 USDT against 1.1 shares, its whole supply.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation (unverified Solidity) is a Yearn-style vault named "Test Aave USDT vVault" over USDT. It carries OpenZeppelin's ERC20Permit: permit(owner,spender,value,deadline,v,r,s) and a permit(owner,spender,value,deadline,bytes) variant both rebuild the EIP-712 Permit digest, recover the signer with ECDSA and revert with "ERC20Permit: invalid signature" unless it equals owner. Simulated at the block, a fresh key's signature is accepted by both entry points and the same signature for another owner reverts. approve(spender,value) sets the same allowance for the caller with no signature. Under EIP-8151 ecrecover returns nothing for an owner with real code, so that owner's permits fail; nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e is absent from the implementation code.
- Ruled out: loss of the act itself: approve called directly by the owner returns true at the block.
- Ruled out: a fixed gas amount for the recovery: the code carries OpenZeppelin ECDSA's revert strings and the scanner found no constant gas; no replay exists to test it.
- Ruled out: the copies of this code (4 more addresses per the study) were not read; this card is this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
