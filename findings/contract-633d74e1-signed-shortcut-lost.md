---
id: contract-633d74e1-signed-shortcut-lost
format: 2
title: Vault share permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: a holder that moves to real code can still call approve itself.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x633d74e10ff1f2f88e879ce054cbd1339b75b73c'
  code: bytecode
  code_url: https://etherscan.io/address/0x633d74e10ff1f2f88e879ce054cbd1339b75b73c#code
  proxy_of: '0x732239084c83b22794bbebc404bec0d9b1092a34'
  copies: 2
  family: 97288ea8c9f609948073350629f7c444
  upgradeable: 'yes'
  admin: '0x95e3f8b1e3de0a7a85a0bef9c85de5a4e6ef9562'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x732239084c83b22794bbebc404bec0d9b1092a34'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the vault's code has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x732239084c83b22794bbebc404bec0d9b1092a34'
  fn: approve(address,uint256)
  says: the vault's code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x732239084c83b22794bbebc404bec0d9b1092a34'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-typehash
  bytecode: '0x732239084c83b22794bbebc404bec0d9b1092a34'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit type
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x732239084c83b22794bbebc404bec0d9b1092a34'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: signer-check
  bytecode: '0x732239084c83b22794bbebc404bec0d9b1092a34'
  has: 816001600160a01b03161461212a576040516325c0072360e11b
  says: permit reverts with ERC2612InvalidSigner unless the recovered address equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: initialized
  storage: '0x633d74e10ff1f2f88e879ce054cbd1339b75b73c'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: 'the proxy''s OpenZeppelin Initializable slot is 1: initialize has run'
  for:
  - what
- id: supply
  call: '0x633d74e10ff1f2f88e879ce054cbd1339b75b73c'
  fn: totalSupply()(uint256)
  is: 2399998080
  says: 2,399,998,080 base units of vault shares are outstanding at the block
  for:
  - what
- id: code-here-notes
  code: '0x633d74e10ff1f2f88e879ce054cbd1339b75b73c'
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
- who: r-633d74e1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Vault proxy with an unverified implementation (candidate); the proxy is initialized and shares are outstanding.
    Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Implementation bytecode has permit (Permit typehash, ecrecover, ERC2612InvalidSigner), approve beside it and no 1271 selector; initialized slot 1 and totalSupply read at the block"
  claims: "b0afac7540b959ae906267824f9b555fbad6659550e3984d31a2187f2a56ed43"
related: []
---

## What happens

This vault lets share holders approve a spender by an ECDSA permit signature or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still signs. It is initialized and has shares outstanding at the block.

## Evidence

- The [vault code](https://etherscan.io/address/0x732239084c83b22794bbebc404bec0d9b1092a34#code) has permit: it recovers the signer with ECDSA, reverts unless it is the owner, and asks no ERC-1271.
- The same [vault code](https://etherscan.io/address/0x732239084c83b22794bbebc404bec0d9b1092a34#code) has approve, the direct call that sets the same allowance.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin v5 transparent proxy; its unverified implementation is a Morpho vault (ERC-4626 shares over Morpho Blue 0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb, with supply and withdraw queues, curator, allocators, skim) whose share token is OpenZeppelin ERC20PermitUpgradeable. permit (0xd505accf) reverts ERC2612ExpiredSignature after the deadline, hashes the Permit typehash with the owner's nonce (namespaced Nonces slot 0x5ab42ced...bb00, incremented), recovers the signer through ECDSA (s upper bound check, then a staticcall to precompile 1 with all remaining gas at 0x46b6), and reverts ERC2612InvalidSigner unless the recovered address equals the owner argument; it then sets the allowance. No ERC-1271 selector is in the code. approve (0x095ea7b3) sets the same allowance from the caller. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it; approve, transfer, withdraw and redeem stay open to it by direct call. Judged from bytecode: the implementation has no verified source.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount for the recovery: every staticcall in the implementation, the precompile call included, forwards GAS (bytes 5afa); none passes a constant.
- Ruled out: An ERC-1271 path for holders with code: selector 0x1626ba7e is absent from the implementation code.
- Ruled out: A second recovery site: the ECDSA s upper bound constant and the precompile-1 staticcall pattern each occur once in the code; the scanner also counts one recovery.
- Ruled out: A rated issue from a signature another party relies on later: permit is checked in the same call that uses it.
- Ruled out: Use in the 90 days to the block: the dossier records no call and no recovery; the dossier lists no copies or dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
