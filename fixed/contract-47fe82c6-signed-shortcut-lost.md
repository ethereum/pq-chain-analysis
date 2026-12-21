---
id: contract-47fe82c6-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only holders who move their accounts to real code lose permit; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  code: bytecode
  code_url: https://etherscan.io/address/0x47fe82c60cdc848afad0d331eb6c7a4611d69229#code
  copies: 1
  upgradeable: 'no'
  admin: '0xec36df3f0fe20317d83425b0c34534350e84ec4e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-fn
  selector: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - what
- id: deposit-fn
  selector: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  fn: deposit(uint256,address)
  says: the code has an ERC-4626 deposit that issues shares
  for:
  - what
- id: permit-typehash
  bytecode: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9888888
  says: permit hashes the EIP-2612 Permit typehash with its arguments
  for:
  - evidence-1
- id: permit-recover
  bytecode: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the signature is recovered by a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-match
  bytecode: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  has: 5b9050896001600160a01b0316816001600160a01b031614611a6657
  says: permit continues only when the recovered address equals the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-revert
  bytecode: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'otherwise permit reverts with ''ERC20Permit: invalid signature'''
  for:
  - evidence-1
- id: permit-approve
  bytecode: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  has: 5b611a718a8a8a611c7056
  says: after the match permit calls the internal approve routine at 0x1c70
  for:
  - evidence-2
  - justification
- id: approve-body
  bytecode: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  has: 5b6000336109d0818585611c70565b6001915050
  says: approve calls the same internal approve routine with the caller as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: asset
  call: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  fn: asset()(address)
  is: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  says: the vault's underlying asset is stETH
  for:
  - what
- id: supply
  call: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  fn: totalSupply()(uint256)
  is: 0
  says: no vault shares are in issue at the block
  for:
  - what
- id: steth-held
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  is: 1
  says: the vault holds 1 wei of stETH
  for:
  - what
- id: code-here-notes
  code: '0x47fe82c60cdc848afad0d331eb6c7a4611d69229'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-47fe82c6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified ERC-4626 stETH vault read from bytecode (candidate); no shares at the block, whose empty. Refuter
    agreed. Reader added a code check so the reviewer notes are backed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ ERC20Permit bytecode: permit needs ecrecover == owner, approve direct; no shares exist, asset is stETH"
  claims: "cb4c85126d7d662d2eb9fa141fcf578e964cee30e214cce714b2a5825b811be4"
related: []
---

## What happens

This unverified stETH vault lets share holders grant an allowance by ECDSA-signed permit or by approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. No shares exist at the block; the vault holds 1 wei of stETH.

## Evidence

- [permit](https://etherscan.io/address/0x47fe82c60cdc848afad0d331eb6c7a4611d69229#code) recovers the signer with ECDSA and reverts unless it is the holder; the code holds no ERC-1271 selector.
- [approve](https://etherscan.io/address/0x47fe82c60cdc848afad0d331eb6c7a4611d69229#code) sets the caller's own allowance through the same internal step permit ends in.

## Reviewer notes

### Mechanism

Unverified bytecode (14,532 bytes), compiled from OpenZeppelin 4.x ERC20Permit, ERC4626 and Ownable (revert strings 'ERC20Permit: invalid signature', 'Ownable: new owner is the zero address'; strings 'STETHVault: ...', EIP-712 name 'Xex Yield stETH'). permit (0xd505accf) checks the deadline (0x191b), hashes the EIP-2612 typehash with owner, spender, value and the incremented nonce (0x196c, nonce bump at 0x29f2), builds the 0x1901 digest (0x2a1a), recovers through OpenZeppelin ECDSA.tryRecover (0x2e81: s-bound check, then STATICCALL to address 1 with all remaining gas at 0x2efb), requires the recovered address to equal owner (EQ at 0x1a1a, else 'ERC20Permit: invalid signature') and then calls the internal _approve at 0x1c70. approve (0x095ea7b3, body 0x09c2) calls the same _approve with CALLER as owner, so the act permit performs stays open by a direct call. The ecrecover site is reached only from permit (0x2a47 is called only at 0x19ff).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b appears anywhere in the runtime code.
- Ruled out: a second signed path: the code has one recovery site (0x2efb), reached only through 0x2a47, which only permit calls (0x19ff).
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS (0x2efa), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a proxy: the code has no DELEGATECALL; the tool reads it as not upgradeable.
- Ruled out: replays or real recoveries: the dossier lists none in the trace window or the study's replay record, and no call in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
