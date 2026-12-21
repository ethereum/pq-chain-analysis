---
id: contract-ea912e1a-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea912e1afa137c15f1638142e32f978e92fbce39'
  code: bytecode
  code_url: https://etherscan.io/address/0xea912e1afa137c15f1638142e32f978e92fbce39#code
  copies: 2
  family: 3efe49d5f6942e20a6361601bf278fde
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Approve spenders with a direct approve call once a holder's account takes real code; its signed permits
  stop working.
evidence_level: bytecode
checks:
- id: name
  call: '0xea912e1afa137c15f1638142e32f978e92fbce39'
  fn: name()(string)
  is: Balancer DAI-USDT Fixed Rate Pool
  says: the token is the share of the Balancer DAI-USDT Fixed Rate Pool
  for:
  - what
- id: ecrec
  bytecode: '0xea912e1afa137c15f1638142e32f978e92fbce39'
  has: 60018783868660405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa1580156137f9573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b0381161580159061382f5750876001600160a01b0316816001600160a01b031614
  says: the code calls ecrecover (address 1) with all gas and requires a nonzero result equal to the given account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xea912e1afa137c15f1638142e32f978e92fbce39'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xea912e1afa137c15f1638142e32f978e92fbce39'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x99838995D616B3869BE89e100C0102af24C98Ce9'
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  - '4102444800'
  - 27
  - '0x122f7017d3fee7b24e77bcc19f23d95b9da567700d937a2ef2bafb65729f923c'
  - '0x29087a6821c5e0cf853db9e69106e8b9cab3efa0fdaf94ab3906667f2ed671d9'
  is: []
  says: 'a permit signed by a fresh key with no code succeeds at the block: the signed path is live'
  for:
  - evidence-2
  - what
- id: permit-bad
  call: '0xea912e1afa137c15f1638142e32f978e92fbce39'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x99838995D616B3869BE89e100C0102af24C98Ce9'
  - '0x000000000000000000000000000000000000dEaD'
  - '1001'
  - '4102444800'
  - 27
  - '0x122f7017d3fee7b24e77bcc19f23d95b9da567700d937a2ef2bafb65729f923c'
  - '0x29087a6821c5e0cf853db9e69106e8b9cab3efa0fdaf94ab3906667f2ed671d9'
  reverts_with: BAL#504
  says: 'the same signature over another amount is refused: the recovered signer must be the owner'
  for:
  - evidence-2
- id: approve-ok
  call: '0xea912e1afa137c15f1638142e32f978e92fbce39'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x99838995D616B3869BE89e100C0102af24C98Ce9'
  is: true
  says: a holder can approve a spender directly, without a signature
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xea912e1afa137c15f1638142e32f978e92fbce39'
  fn: getPausedState()(bool,uint256,uint256)
  is:
  - false
  - 1674804899
  - 1677396899
  says: the pool is not paused and its pause window and buffer ended in 2023
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-ea912e1a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: permit is ECDSA only, approve stays open; bytecode evidence, card stays
    a candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode ecrecover compared with owner, no 1271 selector; fresh permit succeeds and altered one fails (live); approve direct"
  claims: "40e12ffdd1d8993ed80b76aabe9665015bb1bd8ddb879b1e29ee7a5359fcc91b"
related: []
---

## What happens

This Balancer DAI-USDT pool share token lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses the signed permit only; an EIP-7702 delegation keeps working.

## Evidence

- [The permit check](https://etherscan.io/address/0xea912e1afa137c15f1638142e32f978e92fbce39#code) recovers the signer with ecrecover and requires it to be the owner; the code has no ERC-1271 query.
- [A freshly signed permit](https://etherscan.io/address/0xea912e1afa137c15f1638142e32f978e92fbce39#code) succeeds on this pool, and the same signature over another amount is refused.

## Reviewer notes

### Mechanism

Unverified code. permit (0xd505accf) builds the EIP-712 digest under DOMAIN_SEPARATOR 0x9357d6c4..., calls the ecrecover precompile (address 1) with all remaining gas at offset 0x37a0, and accepts only a nonzero result equal to the owner argument; a mismatch reverts BAL#504. No ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the code. approve (0x095ea7b3) sets the allowance from the caller without a signature. The other STATICCALLs in the code are external calls guarded by EXTCODESIZE, not recoveries. State at the block: getPausedState returns not paused with pause window end 1674804899 and buffer end 1677396899, both in the past, so the pool cannot be paused again; inRecoveryMode is false; the pool is registered in the Balancer Vault with DAI, USDT and its own share token. A permit signed by a fresh key (nonce 0, deadline 4102444800) succeeds in an eth_call at the block, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a closed path: the pool is not paused, its pause window ended in 2023, and a fresh permit succeeds at the block.
- Ruled out: a rated issue: the recovery forwards all gas (GAS before STATICCALL), so no fixed gas amount breaks under the change.
- Ruled out: another copy: the dossier counts 2 addresses with this code; this card is about this address only, which is in use (11 transactions in the 90 days to the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
