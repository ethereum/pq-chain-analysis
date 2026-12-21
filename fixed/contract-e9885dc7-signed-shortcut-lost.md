---
id: contract-e9885dc7-signed-shortcut-lost
format: 2
title: Swapsicle LP permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves to real code; that holder then approves by a direct call instead.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9885dc7aff2e9c0f837947fa9e96b2f275cc444'
  project: swapsicle
  code: bytecode
  code_url: https://etherscan.io/address/0xe9885dc7aff2e9c0f837947fa9e96b2f275cc444#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Approve spenders with a direct approve call instead of a permit signature once your account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xe9885dc7aff2e9c0f837947fa9e96b2f275cc444'
  fn: name()(string)
  is: Swapsicle LP Token
  says: the contract names itself the Swapsicle LP Token on chain
  for:
  - project
  - what
- id: token0
  call: '0xe9885dc7aff2e9c0f837947fa9e96b2f275cc444'
  fn: token0()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the pool's first token is USDC
  for:
  - what
- id: token1
  call: '0xe9885dc7aff2e9c0f837947fa9e96b2f275cc444'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: permit-cmp
  bytecode: '0xe9885dc7aff2e9c0f837947fa9e96b2f275cc444'
  has: 5afa15801561184d573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906118835750886001600160a01b0316816001600160a01b031614
  says: permit calls the precompile with all remaining gas and requires the recovered address to be non-zero and
    equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0xe9885dc7aff2e9c0f837947fa9e96b2f275cc444'
  data: '0xd505accf00000000000000000000000030dafe98718bd5a2a34a6797ae0ee6a8eff36f6e000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bc9069e050ccaa5965cd390dc098829264a5e23e0b9f39f510b2546f3b4f302d41fe85cf70fd39643a51741915f091af82a668a2c64e1a0196ed6ea86cfc0b8b1'
  is: 0x
  says: a permit signed with ECDSA by a fresh key for its own address is accepted at the block
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0xe9885dc7aff2e9c0f837947fa9e96b2f275cc444'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bc9069e050ccaa5965cd390dc098829264a5e23e0b9f39f510b2546f3b4f302d41fe85cf70fd39643a51741915f091af82a668a2c64e1a0196ed6ea86cfc0b8b1'
  reverts_with: 'Sicle: INVALID_SIGNATURE'
  says: 'the same signature with an owner that did not sign it reverts with Sicle: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0xe9885dc7aff2e9c0f837947fa9e96b2f275cc444'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x30dafe98718bd5a2a34a6797ae0ee6a8eff36f6e'
  is: true
  says: a direct approve call from a holder's own address succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sel
  selector: '0xe9885dc7aff2e9c0f837947fa9e96b2f275cc444'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - action
  - evidence-2
- id: no1271
  selector: '0xe9885dc7aff2e9c0f837947fa9e96b2f275cc444'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e9885dc7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Swapsicle USDC/WETH LP token (unverified, Uniswap V2 style): permit takes only an ECDSA signature
    equal to the owner (Sicle: INVALID_SIGNATURE otherwise), no ERC-1271 path; direct approve works: migration notice,
    INFORMATIONAL (PQ-19), down from the study''s LOW. Bytecode evidence plus a test permit at the block; a candidate.
    The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad eth_calls show ECDSA permit accepted for the signer and reverting 'Sicle: INVALID_SIGNATURE' for another owner; no isValidSignature; direct approve returns true"
  claims: "789429097bbb7de219c6d201d16260f3fac84df8f5a6e48946ad6ab05680d564"
related: []
---

## What happens

This Swapsicle USDC/WETH pool lets a holder of its LP token approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and a direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xe9885dc7aff2e9c0f837947fa9e96b2f275cc444#code) recovers the signer with ECDSA and reverts with Sicle: INVALID_SIGNATURE unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0xe9885dc7aff2e9c0f837947fa9e96b2f275cc444#code) sets an allowance for its caller and takes no signature.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (selectors of swap, mint, burn, skim, sync, permit, nonces, DOMAIN_SEPARATOR). permit(owner, spender, value, deadline, v, r, s) reverts past the deadline, increments nonces[owner], builds the EIP-712 digest with PERMIT_TYPEHASH 0x6e71...26c9, and calls the ecrecover precompile with all remaining gas (GAS before STATICCALL). It then requires the recovered address to be non-zero and equal to owner, else it reverts with Sicle: INVALID_SIGNATURE, and sets the allowance. Under EIP-8151 an owner whose account holds real code recovers nothing, so its permits revert. A call to permit with a signature made for this check by a fresh key succeeds at the block; the same signature with another owner reverts with that reason. approve(spender, value) sets an allowance for the caller with no signature and returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS then STATICCALL, in the bytecode check permit-cmp).
- Ruled out: an ERC-1271 path for owners with code: the code holds no isValidSignature(bytes32,bytes) selector.
- Ruled out: a proxy or upgrade: the scaffold reads no proxy and upgradeable no; the pair has no upgrade function in its selectors.
- Ruled out: copies: the dossier lists none, and its factory reports one pair.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
