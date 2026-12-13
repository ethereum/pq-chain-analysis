---
id: contract-9d12b4c8-signed-shortcut-lost
format: 2
title: Token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve still does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  code: bytecode
  code_url: https://etherscan.io/address/0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737#code
  copies: 7
  family: 8adcf041df3f2885720f8891ca29f332
  upgradeable: 'no'
  admin: '0xe757fb168a653ec85109de57313b408f991259ee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders that an account with real code must call approve itself; its permit signatures stop counting.
evidence_level: bytecode
checks:
- id: code
  code: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  is: contract
  bytes: 4067
  says: the address holds the 4,067-byte runtime code read for this card
  for:
  - notes
- id: name
  call: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: name()(string)
  args: []
  is: Ethereum
  says: the token names itself Ethereum
  for:
  - what
- id: symbol
  call: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: symbol()(string)
  args: []
  is: ETH
  says: the token's symbol is ETH
  for:
  - what
- id: supply
  call: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: totalSupply()(uint256)
  args: []
  is: '100000000000000000000000000000000000000000000'
  says: tokens are in circulation at the block
  for:
  - notes
- id: domain
  call: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: DOMAIN_SEPARATOR()(bytes32)
  args: []
  is: '0xe4a0c8fa3b4d9865c241b4f2dd39c58510e2ce02845bde32b22e4bfab891f5b3'
  says: the permit domain answers at the block
  for:
  - notes
- id: owner
  call: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: owner()(address)
  args: []
  is: '0xe757fb168a653ec85109de57313b408f991259ee'
  says: the owner at the block
  for:
  - notes
- id: sel-permit
  selector: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an ERC-2612 permit function
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - evidence-2
  - what
- id: precompile-call
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 0x01 that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: permit-cmp
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 146104fc576040516325c0072360e11b8152
  says: permit requires the recovered address to equal the owner, else reverts ERC2612InvalidSigner (0x4b800e46
    as 0x25c00723 << 1)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector, plain or shifted
  for:
  - evidence-1
  - what
- id: permit-approve
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 6105078a8a8a61055056
  says: after the signer check, permit jumps to the internal approve step at 0x0550
  for:
  - evidence-2
  - justification
  - what
- id: approve-caller
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 5f3361030d81858561055056
  says: approve jumps to the same internal step at 0x0550 with the caller (CALLER) as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-internal
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 5b61055d838383600161089356
  says: the internal step at 0x0550 calls _approve with the Approval event on
  for:
  - evidence-2
- id: deadline
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 4211156104015760405163313c898160e11b
  says: permit reverts ERC2612ExpiredSignature once block.timestamp passes the signed deadline
  for:
  - notes
- id: nonce
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: '600760205260409020805460018101909155'
  says: permit uses and increments the owner's nonce in mapping slot 7
  for:
  - notes
- id: no-1271-shifted
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 0b135d3f
  absent: true
  says: the one-bit-shifted ERC-1271 selector is not in the code either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This ERC-20 token, which names itself Ethereum (ETH), lets a holder approve a spender by an ECDSA permit signature or by calling approve directly. A holder whose account takes real code can no longer use permit and still has approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737#code) recovers the signer with ecrecover and requires it to equal the holder; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737#code) sets the same allowance for the caller through the same internal step, with no signature.

## Reviewer notes

### Mechanism

Unverified code (4,067 bytes), read from the runtime bytecode. permit (0xd505accf, entry 0x03d8) reverts with ERC2612ExpiredSignature when block.timestamp > deadline (0x03da), increments nonces[owner] (mapping slot 7, 0x0438-0x0449), builds the EIP-712 digest, and ECDSA.tryRecover calls precompile 0x01 by STATICCALL with all remaining gas (0x0b99-0x0baf). The result must equal the owner argument, else ERC2612InvalidSigner (0x04cc-0x04de); then it calls the internal _approve at 0x0550 (0x04fd). approve (0x095ea7b3) calls the same 0x0550 with CALLER as owner (0x0301-0x030c). _approve (0x0893) only rejects a zero owner or spender. The per-call guards read are the deadline argument and the owner's own nonce.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor its one-bit-shifted form 0b135d3f is in the code; the recovered address is compared with the owner argument only.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x0bae), so EIP-8151's higher price breaks nothing with nobody migrating.
- Ruled out: a signature re-checked later (PQ-15): the permit signature is checked in the same call that uses it.
- Ruled out: an implementation used only by proxies: the dispatcher has no delegatecall and the token's own state (name, supply) is read at this address.

### Questions

- No check yet shows that no stored flag or owner action can stop permit, so the path is not shown live; the bytecode suggests onlyOwner guards only renounceOwnership and transferOwnership.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
