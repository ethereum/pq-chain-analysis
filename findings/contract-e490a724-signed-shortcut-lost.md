---
id: contract-e490a724-signed-shortcut-lost
format: 2
title: Bluechips pool token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe490a7247f125c21a7d09dccb4e0dc23f72a7644'
  code: decompiled
  code_url: code/0x67bde4ab037d3bd6cbcf41fe79cc136b5402c5d2ff1e3db2cfa506658fa21640.sol
  copies: 6
  family: 732f0803ea1c8d9c44f78c070d62cf4f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 53
impact: liveness
action: Tell holders to call approve directly instead of permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xe490a7247f125c21a7d09dccb4e0dc23f72a7644'
  fn: name()(string)
  is: Bluechips
  says: the token's name at the block is Bluechips
  for:
  - what
- id: vault
  call: '0xe490a7247f125c21a7d09dccb4e0dc23f72a7644'
  fn: getVault()(address)
  is: '0x975435d633df71340d44df31563911d26592fad4'
  says: the pool token's vault, which holds the share balances and allowances
  for:
  - evidence-2
- id: sel-permit
  selector: '0xe490a7247f125c21a7d09dccb4e0dc23f72a7644'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: sel-approve
  selector: '0xe490a7247f125c21a7d09dccb4e0dc23f72a7644'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - evidence-2
- id: ecrecover
  bytecode: '0xe490a7247f125c21a7d09dccb4e0dc23f72a7644'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: permit-signer
  bytecode: '0xe490a7247f125c21a7d09dccb4e0dc23f72a7644'
  has: 1681810361048e575050
  says: permit compares the recovered address with owner and jumps to the ERC2612InvalidSigner revert on mismatch
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  bytecode: '0xe490a7247f125c21a7d09dccb4e0dc23f72a7644'
  has: 63e1f21c6760e01b81523392
  says: approve calls vault.approve with CALLER as the owner, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xe490a7247f125c21a7d09dccb4e0dc23f72a7644'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: invalid-signer
  bytecode: '0xe490a7247f125c21a7d09dccb4e0dc23f72a7644'
  has: 6325c0072360e11b
  says: the code reverts with ERC2612InvalidSigner (0x4b800e46) when the signer is not the owner
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-e490a724, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Bluechips pool token (name() returns Bluechips; contract.name left empty): permit
    recovers through precompile 1 with all gas, treats a zero result as invalid and reverts ERC2612InvalidSigner
    unless the signer equals the owner, with no ERC-1271 path; approve calls vault.approve with CALLER as owner
    and no signature. Re-rated LOW to INFORMATIONAL, PQ-19: only a holder whose account takes real code loses permit.
    The pool is registered in its unpaused vault 0x9754...fad4, which keeps the balances; whose empty. Candidate
    on bytecode. The family''s 5 other addresses are not covered. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit: ecrecover compared with owner, ERC2612InvalidSigner revert, no 1271 selector; approve calls vault.approve for CALLER"
  claims: "c14f79d298895087c8e0960e4140f557304ad72df9fcf0821c95cbee22cf6be5"
related: []
---

## What happens

This Bluechips pool share token lets a holder approve a spender by an ECDSA-signed permit; the recovered signer must equal the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by direct call stays open.

## Evidence

- permit in the [contract's bytecode](https://etherscan.io/address/0xe490a7247f125c21a7d09dccb4e0dc23f72a7644#code) recovers the signer with ecrecover and reverts unless it equals the owner.
- approve in the [same bytecode](https://etherscan.io/address/0xe490a7247f125c21a7d09dccb4e0dc23f72a7644#code) asks the vault to approve for the caller, with no signature.

## Reviewer notes

### Mechanism

Unverified code (a Balancer V3 style pool token, version() 'TIDE WeightedPool v1', vault 0x9754…fad4). permit (selector 0xd505accf, entry 0x02db) checks the deadline, bumps nonces[owner] (slot 2), hashes the EIP-712 Permit struct, and at 0x3148 calls the ecrecover precompile (PUSH1 0x01 GAS STATICCALL, all gas forwarded, so no fixed gas). At 0x03dd it compares the result with owner and reverts with ERC2612InvalidSigner (0x4b800e46) on mismatch; otherwise it calls vault.approve(owner, spender, amount) (0xe1f21c67). approve (0x095ea7b3, entry 0x1b1c) calls vault.approve(CALLER, spender, amount) with no signature. No ERC-1271 path. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it; the direct approve stays.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the call forwards GAS (bytes 60015afa), so nothing breaks with nobody migrating.
- Ruled out: a proxy or upgrade path: the tool read no proxy and upgradeable no; the address is the pool itself (getVault and DOMAIN_SEPARATOR answer here).
- Ruled out: other copies of the code (6 in the family) are not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
