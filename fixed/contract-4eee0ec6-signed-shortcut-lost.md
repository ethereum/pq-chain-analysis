---
id: contract-4eee0ec6-signed-shortcut-lost
format: 2
title: Shibnobi DAI/WETH LP permit fails for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only when a holder moves its own account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4eee0ec6f6baeff0089933b6569e01ce3015597d'
  project: shibnobi
  code: bytecode
  code_url: https://etherscan.io/address/0x4eee0ec6f6baeff0089933b6569e01ce3015597d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell liquidity providers to approve LP tokens by a direct call instead of a signed permit once their accounts
  take real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x4eee0ec6f6baeff0089933b6569e01ce3015597d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x4eee0ec6f6baeff0089933b6569e01ce3015597d'
  fn: approve(address,uint256)
  says: the code has approve, a direct-call path to set an allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x4eee0ec6f6baeff0089933b6569e01ce3015597d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - notes
- id: ecrecover-check
  bytecode: '0x4eee0ec6f6baeff0089933b6569e01ce3015597d'
  has: 6020604051602081039080840390855afa158015612f8157
  says: permit calls the ecrecover precompile with STATICCALL, forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-cmp
  bytecode: '0x4eee0ec6f6baeff0089933b6569e01ce3015597d'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614158015612ff557508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b61306757
  says: after the recovery, permit continues only if the recovered address is not zero and equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x4eee0ec6f6baeff0089933b6569e01ce3015597d'
  has: 536869626e6f62693a20494e56414c49445f5349474e4154555245
  says: 'permit reverts with ''Shibnobi: INVALID_SIGNATURE'' when the recovered address is zero or not the owner'
  for:
  - evidence-1
  - what
- id: typehash
  call: '0x4eee0ec6f6baeff0089933b6569e01ce3015597d'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit uses the standard EIP-2612 permit type hash
  for:
  - what
- id: lp-name
  call: '0x4eee0ec6f6baeff0089933b6569e01ce3015597d'
  fn: name()(string)
  is: Shibnobi LPs
  says: the LP token names itself Shibnobi LPs on chain
  for:
  - project
  - what
- id: token0
  call: '0x4eee0ec6f6baeff0089933b6569e01ce3015597d'
  fn: token0()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: token0 is DAI
  for:
  - what
- id: token1
  call: '0x4eee0ec6f6baeff0089933b6569e01ce3015597d'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token1 is WETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4eee0ec6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Shibnobi DAI/WETH LP pair (unverified Uniswap V2 style): permit requires the recovered address
    non-zero and equal to the owner, no ERC-1271; approve stays open. PQ-19, INFORMATIONAL (re-rated from LOW),
    candidate on bytecode. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has permit, a precompile recovery, recovered==owner compare and Shibnobi: INVALID_SIGNATURE, no isValidSignature; a direct approve call returns true at block 26438999"
  claims: "6a178ae3f1cc0584cf2f332eb6be3bf50966f1ae8354ee6e85aa728e67753492"
related: []
---

## What happens

This Shibnobi DAI/WETH pool lets an LP token holder grant an allowance with an ECDSA-signed permit. Permit requires the recovered address to be the owner, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- The [contract's code](https://etherscan.io/address/0x4eee0ec6f6baeff0089933b6569e01ce3015597d#code) has permit, which reverts with INVALID_SIGNATURE unless the recovered address is the owner, and approve.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 style pair (token0 DAI, token1 WETH, LP name "Shibnobi LPs"). permit (0xd505accf) builds the EIP-712 digest from PERMIT_TYPEHASH 0x6e71edae... and the stored nonce, calls the ecrecover precompile (address 1) with STATICCALL forwarding all remaining gas, then requires recovered != 0 and recovered == owner, else reverts "Shibnobi: INVALID_SIGNATURE"; on success it calls the internal approve. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for it. approve (0x095ea7b3), transfer and transferFrom remain direct-call paths for the same holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the code has no isValidSignature selector and permit compares only with the recovered address.
- Ruled out: a fixed gas amount: the precompile call takes GAS (all remaining gas), so the higher recovery price breaks nothing by itself.
- Ruled out: an unused implementation or proxy: the address is a standalone pair with its own token0, token1, reserves and LP supply at the block, and the scaffold read no proxy.
- Ruled out: a signature held and acted on by another party: a permit is used at once by whoever submits it; the holder can always approve directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
