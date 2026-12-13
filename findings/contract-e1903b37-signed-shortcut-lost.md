---
id: contract-e1903b37-signed-shortcut-lost
format: 2
title: Squeek Chain holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only permit stops for a holder whose account takes real code; approve still works, so no right is
  lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1903b371e1db1afd5b75c620b3e9a66a1568438'
  code: bytecode
  code_url: https://etherscan.io/address/0xe1903b371e1db1afd5b75c620b3e9a66a1568438#code
  copies: 2
  family: cb14d2bfc3a6323c85abfa0df28d4e8e
  upgradeable: 'no'
  admin: '0x23a0eb77187e9d88b568b4d0800a994413880112'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell holders to use approve instead of permit before moving their accounts to real code; the token cannot
  be upgraded.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xe1903b371e1db1afd5b75c620b3e9a66a1568438'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - what
- id: permit-signer
  bytecode: '0xe1903b371e1db1afd5b75c620b3e9a66a1568438'
  has: 611f7f565b80f35b6325c0072360e11b
  says: permit goes to _approve when the recovered signer equals the owner, and otherwise reverts with ERC2612InvalidSigner
    (0x4b800e46)
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  bytecode: '0xe1903b371e1db1afd5b75c620b3e9a66a1568438'
  has: 60015afa
  says: the signature is recovered by a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: approve-direct
  bytecode: '0xe1903b371e1db1afd5b75c620b3e9a66a1568438'
  has: 6024359033611f7f56
  says: approve passes the caller as owner to the same _approve routine permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xe1903b371e1db1afd5b75c620b3e9a66a1568438'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: symbol
  call: '0xe1903b371e1db1afd5b75c620b3e9a66a1568438'
  fn: symbol()(string)
  is: SQK
  says: the token's symbol is SQK
  for:
  - what
- id: supply
  call: '0xe1903b371e1db1afd5b75c620b3e9a66a1568438'
  fn: totalSupply()(uint256)
  is: '210000000000000000000000000'
  says: 210 million SQK are held by the token's holders
  for:
  - whose
- id: no-proxy
  storage: '0xe1903b371e1db1afd5b75c620b3e9a66a1568438'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
- id: no-upgrade
  selector: '0xe1903b371e1db1afd5b75c620b3e9a66a1568438'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
- id: tname
  call: '0xe1903b371e1db1afd5b75c620b3e9a66a1568438'
  fn: name()(string)
  is: Squeek Chain
  says: the token's name is Squeek Chain
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e1903b37, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Squeek Chain (SQK), unverified (disassembly): permit recovers with all-gas ecrecover and reverts
    ERC2612InvalidSigner (0x4b800e46) unless the signer is the holder, no ERC-1271; approve passes the caller to
    the same approval routine. A holder whose account takes real code loses only permit: PQ-19, INFORMATIONAL. Not
    upgradeable; holds 0 ETH and 761 wei of its own token. Refuter agreed on every part. Candidate: bytecode evidence.
    No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: permit goes to _approve only when the all-gas ecrecover result equals the owner, else reverts 0x4b800e46; approve passes the caller to the same routine; no ERC-1271 in any form; not upgradeable"
  claims: "345c908bb1982fe02d43cb4236cdb2f527ead4b0074455318a2495c7073995de"
related: []
---

## What happens

The Squeek Chain (SQK) token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. Permit requires the recovered address to be the holder, so a holder whose account takes real code can no longer use it; an EIP-7702 delegation keeps working.

## Evidence

- The unverified [contract code](https://etherscan.io/address/0xe1903b371e1db1afd5b75c620b3e9a66a1568438#code) reverts permit unless the recovered signer is the holder, and asks no ERC-1271 wallet.
- In the same [code](https://etherscan.io/address/0xe1903b371e1db1afd5b75c620b3e9a66a1568438#code), approve sets the allowance of the caller itself, with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode, read by disassembly. permit (0xd505accf, entry 0x0570) checks the deadline (ERC2612ExpiredSignature), increments nonces[owner] (slot 7 mapping), hashes the standard Permit typehash with the EIP-712 domain, recovers the signer at 0x207c (rejects high s, STATICCALL to precompile 1 with all remaining gas), and at 0x067d compares it with owner: equal goes to _approve (0x1f7f), else reverts ERC2612InvalidSigner (0x4b800e46). approve (0x095ea7b3, entry 0x1969) calls the same _approve with CALLER as owner. The recovery routine 0x207c is called only from permit. The other STATICCALL (0x1c7e) goes to the Uniswap V3 position manager 0xc36442b4…fe88, not a recovery.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS (all remaining gas), so the higher price breaks nothing by itself.
- Ruled out: an upgrade path: the EIP-1967 implementation slot is empty and the code has no upgradeTo.
- Ruled out: another signed path: the only recovery routine is reached only from permit.
- Ruled out: replays: the dossier lists none for this code family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
