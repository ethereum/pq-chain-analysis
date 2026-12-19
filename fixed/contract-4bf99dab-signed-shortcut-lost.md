---
id: contract-4bf99dab-signed-shortcut-lost
format: 2
title: Eden DAO stETH vault loses permit for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account takes real code still approves or withdraws
  by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4bf99dab15ca5da9ff6a0489509a8f196f9dff9f'
  code: bytecode
  code_url: https://etherscan.io/address/0x4bf99dab15ca5da9ff6a0489509a8f196f9dff9f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc7af29a29dbebc4437736fa61b209f95703c5d84'
value:
  usd: 1466
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve vault shares with a direct approve call instead of permit before moving a holder's account to real
  code.
evidence_level: bytecode
checks:
- id: asset
  call: '0x4bf99dab15ca5da9ff6a0489509a8f196f9dff9f'
  fn: asset()(address)
  args: []
  is: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  says: the vault's asset is Lido stETH
  for:
  - what
- id: name
  call: '0x4bf99dab15ca5da9ff6a0489509a8f196f9dff9f'
  fn: name()(string)
  args: []
  is: EDEN DAO LIDO STAKED ETH VAULT
  says: the contract names itself the Eden DAO Lido staked ETH vault
  for:
  - what
- id: steth-held
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4bf99dab15ca5da9ff6a0489509a8f196f9dff9f'
  is: '816309407715506503'
  says: the vault holds about 0.816 stETH
  for:
  - what
  - whose
- id: supply
  call: '0x4bf99dab15ca5da9ff6a0489509a8f196f9dff9f'
  fn: totalSupply()(uint256)
  args: []
  is: '572290203872468992'
  says: about 0.572 shares are outstanding
  for:
  - whose
- id: owner-shares
  call: '0x4bf99dab15ca5da9ff6a0489509a8f196f9dff9f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7af29a29dbebc4437736fa61b209f95703c5d84'
  is: '0'
  says: the owner holds no shares, so the shares belong to other depositors
  for:
  - whose
- id: permit-sel
  selector: '0x4bf99dab15ca5da9ff6a0489509a8f196f9dff9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: permit-sig
  bytecode: '0x4bf99dab15ca5da9ff6a0489509a8f196f9dff9f'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 permit typehash used to build the signed digest
  for:
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x4bf99dab15ca5da9ff6a0489509a8f196f9dff9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: INVALID_SIGNER
  says: permit recovers the signer and refuses one that is not the owner named in the call
  for:
  - evidence-1
- id: no1271
  bytecode: '0x4bf99dab15ca5da9ff6a0489509a8f196f9dff9f'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: approve-runs
  call: '0x4bf99dab15ca5da9ff6a0489509a8f196f9dff9f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a holder can set the same allowance by a direct approve call
  for:
  - action
  - justification
  - what
- id: withdraw-sel
  selector: '0x4bf99dab15ca5da9ff6a0489509a8f196f9dff9f'
  fn: withdraw(uint256,address,address)
  says: the code dispatches a direct withdraw
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4bf99dab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ERC-4626 stETH vault (Eden DAO): permit checks only an ECDSA signature (reverts INVALID_SIGNER),
    with no ERC-1271 selector; approve and withdraw run directly from an ordinary caller at the block, and the vault
    is not paused. Re-rated LOW -> INFORMATIONAL PQ-19, liveness. Holds 0.816 stETH for depositors (the owner holds
    no shares). Candidate on bytecode evidence. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers by ecrecover only (typehash present, INVALID_SIGNER revert, no 1626ba7e) while direct approve runs and withdraw is dispatched; all node checks ok at the block"
  claims: "b04fe8ac752c2b2942522f5daee8ae88747bbfd8e445e0a3d865572f608a077c"
related: []
---

## What happens

This vault holds Lido stETH for depositors; a holder approves edn-stETH shares by an ECDSA permit signature or by a direct approve call. A holder whose account takes real code can no longer sign permit; an EIP-7702 delegation keeps working, and direct approve and withdraw stay open.

## Evidence

- [Bytecode](https://etherscan.io/address/0x4bf99dab15ca5da9ff6a0489509a8f196f9dff9f#code): permit recovers the signer with ECDSA and reverts INVALID_SIGNER, with no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified bytecode with the selectors of a solmate ERC4626 vault (asset stETH, symbol edn-stETH) plus solmate Auth and a pause flag. permit (0xd505accf) checks the deadline (PERMIT_DEADLINE_EXPIRED), builds the EIP-712 digest with the standard permit typehash 0x6e71edae..., forwards all gas in a STATICCALL to the ecrecover precompile and requires the result to equal the owner argument, else INVALID_SIGNER; then sets the allowance. The code has no ERC-1271 selector 0x1626ba7e. approve (0x095ea7b3) sets the same allowance for msg.sender and runs (returns true from any caller at the block). withdraw/redeem take shares from msg.sender or an approved spender. isPaused is false. No PUSH20 address constant exists in the runtime code (all PUSH20 values are 0xff..ff masks).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas budget for the recovery: the STATICCALL to the precompile passes GAS, so EIP-8151's higher price breaks nothing by itself.
- Ruled out: address constants: no PUSH20 or PUSH32 in the code holds an address; PUSH20 values are all 0xffffffffffffffffffffffffffffffffffffffff masks and PUSH32 values are selectors, event topics, revert strings and masks.
- Ruled out: a closed path: isPaused() is false at the block, and permit reverts with INVALID_SIGNER (not a pause) on a bad signature, so the signed path runs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
