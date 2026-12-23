---
id: contract-a3114422-signed-shortcut-lost
format: 2
title: CandySwap LP holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa31144228d6b3280b894d1a1cd195394a1acda60'
  code: bytecode
  code_url: https://etherscan.io/address/0xa31144228d6b3280b894d1a1cd195394a1acda60#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Approve spenders with a direct approve call from the holder's own address once its account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xa31144228d6b3280b894d1a1cd195394a1acda60'
  fn: name()(string)
  is: CandySwap V2 LPs
  says: the LP token is named CandySwap V2 LPs
  for:
  - what
- id: pair-t0
  call: '0xa31144228d6b3280b894d1a1cd195394a1acda60'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's first token is WETH
  for:
  - what
  - whose
- id: pair-t1
  call: '0xa31144228d6b3280b894d1a1cd195394a1acda60'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pool's second token is USDT
  for:
  - what
  - whose
- id: reserves
  call: '0xa31144228d6b3280b894d1a1cd195394a1acda60'
  fn: totalSupply()(uint256)
  is: '46904157598'
  says: LP tokens are outstanding, so the pool's reserves belong to its liquidity providers
  for:
  - whose
- id: permit-sel
  selector: '0xa31144228d6b3280b894d1a1cd195394a1acda60'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has a permit function
  for:
  - what
- id: approve-sel
  selector: '0xa31144228d6b3280b894d1a1cd195394a1acda60'
  fn: approve(address,uint256)
  says: the contract has a direct approve function
  for:
  - action
  - justification
- id: approve-call
  call: '0xa31144228d6b3280b894d1a1cd195394a1acda60'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: 'true'
  says: a holder can set an allowance by calling approve itself, without a signature
  for:
  - action
  - justification
  - what
- id: cmp
  bytecode: '0xa31144228d6b3280b894d1a1cd195394a1acda60'
  has: 6001600160a01b038116158015906117ef5750886001600160a01b0316816001600160a01b0316145b61184057
  says: after the recovery the code requires the recovered address to be non-zero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: revert-msg
  bytecode: '0xa31144228d6b3280b894d1a1cd195394a1acda60'
  has: 43616e6479537761703a20494e56414c49445f5349474e4154555245
  says: 'the failing branch reverts with CandySwap: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: permit-bad-sig
  call: '0xa31144228d6b3280b894d1a1cd195394a1acda60'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'CandySwap: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the owner reverts at the signature check
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0xa31144228d6b3280b894d1a1cd195394a1acda60'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks an owner with code through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a3114422, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CandySwap WETH/USDT pair (unverified): permit accepts only an ECDSA signature equal to the owner,
    no ERC-1271; approve stays direct. PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode. Refuter
    agreed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires recovered address non-zero and == owner (cmp bytes; bad signature reverts CandySwap: INVALID_SIGNATURE) while direct approve returns true; no ERC-1271 path"
  claims: "8e91f9502237573b7ef3be3f8707c4a2834b81a404657e1e821ae72d573b3edd"
related: []
---

## What happens

This CandySwap pool of WETH and USDT issues LP tokens that holders can approve by an ECDSA-signed permit. Permit accepts only a signature whose recovered address equals the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- The [contract code](https://etherscan.io/address/0xa31144228d6b3280b894d1a1cd195394a1acda60#code) reverts permit with "INVALID_SIGNATURE" unless the recovered address is non-zero and equals the owner argument.

## Reviewer notes

### Mechanism

The code is unverified; it is a Uniswap V2 style pair (token0 WETH, token1 USDT, LP name 'CandySwap V2 LPs'). permit (0xd505accf) first reverts 'CandySwap: EXPIRED' past the deadline, builds the EIP-712 digest (0x1901, DOMAIN_SEPARATOR, PERMIT_TYPEHASH struct), and makes one STATICCALL to the recovery precompile forwarding all gas (GAS opcode, no constant). The returned address must be non-zero and equal to the owner argument, else it reverts 'CandySwap: INVALID_SIGNATURE'; on success it sets the allowance. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts. approve (0x095ea7b3) sets the same allowance for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL at the permit takes its gas from the GAS opcode, so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: other recoveries: the other external calls in the code are token balanceOf/transfer calls and the factory's feeTo; only permit recovers a signer.
- Ruled out: a pause or closed path: permit has no pause flag; a call with a past deadline reverts EXPIRED and one with a future deadline reaches the signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
