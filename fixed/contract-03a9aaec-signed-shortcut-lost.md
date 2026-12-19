---
id: contract-03a9aaec-signed-shortcut-lost
format: 2
title: SLP token holders whose accounts take real code lose permit and keep approve
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval; approve still works by a direct call, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03a9aaecb644d7c52c50fb7b1c95103eb7bdcf52'
  code: bytecode
  code_url: https://etherscan.io/address/0x03a9aaecb644d7c52c50fb7b1c95103eb7bdcf52#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1985
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit for any holder account that moves to real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x03a9aaecb644d7c52c50fb7b1c95103eb7bdcf52'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has a permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x03a9aaecb644d7c52c50fb7b1c95103eb7bdcf52'
  fn: approve(address,uint256)
  says: the contract has a direct approve function
  for:
  - justification
- id: ecdsa-eq
  bytecode: '0x03a9aaecb644d7c52c50fb7b1c95103eb7bdcf52'
  has: 5afa15801561144b573d6000803e3d6000fd5b50506040
  says: the ecrecover STATICCALL forwards all gas and its result is checked
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0x03a9aaecb644d7c52c50fb7b1c95103eb7bdcf52'
  has: 6001600160a01b0316816001600160a01b031614
  says: the recovered address must equal the owner argument
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x03a9aaecb644d7c52c50fb7b1c95103eb7bdcf52'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: mpc
  call: '0x03a9aaecb644d7c52c50fb7b1c95103eb7bdcf52'
  fn: mpc()(address)
  is: '0x2d407ddb06311396fe14d4b49da5f0471447d45c'
  says: the operator key set in the contract
  for:
  - evidence-2
  - whose
- id: mpc-eoa
  code: '0x2d407ddb06311396fe14d4b49da5f0471447d45c'
  is: empty
  says: the mpc is an externally owned account
  for:
  - evidence-2
- id: skim-mpc
  nonce: '0x2d407ddb06311396fe14d4b49da5f0471447d45c'
  is: 11326
  says: the mpc account is live and has sent transactions
  for:
  - whose
- id: mpc-lp
  call: '0x03a9aaecb644d7c52c50fb7b1c95103eb7bdcf52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d407ddb06311396fe14d4b49da5f0471447d45c'
  is: '50457903246171455425'
  says: the mpc holds the LP tokens
  for:
  - evidence-2
  - whose
- id: supply
  call: '0x03a9aaecb644d7c52c50fb7b1c95103eb7bdcf52'
  fn: totalSupply()(uint256)
  is: '50457903246171456425'
  says: total supply is the mpc's balance plus 1,000 units of minimum liquidity
  for:
  - evidence-2
  - whose
- id: skim-forbidden
  call: '0x03a9aaecb644d7c52c50fb7b1c95103eb7bdcf52'
  fn: skim(address,address,uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'AnyswapV2: FORBIDDEN'
  says: only the mpc can take tokens out with skim
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x03a9aaecb644d7c52c50fb7b1c95103eb7bdcf52'
  is: '1100000000000000000'
  says: the contract holds 1.1 WETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-03a9aaec, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified AnyswapV2-template SLP pair token: permit recovers with all gas and must equal the
    owner named in the call, no ERC-1271; a direct approve does the same act. Re-rated LOW -> INFORMATIONAL PQ-19.
    Not retired: only the 1,000 minimum units sit at the zero address and the mpc (no code, live) holds the rest;
    the 1.1 WETH held is the operator''s (only the mpc can skim). Candidate on bytecode evidence. Refuter agreed.
    Reader correction from the verifier: the sentence ''no one called it in the last 90 days'' had no check and
    moved to the notes.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (bad-sig, ecdsa-eq at the block) and approve stays open by a direct call (approve-direct true); no other card for this address"
  claims: "e03e755c88264b5b4a9df33d48eb64b7ebbc7de79041cfcdc5758abed9b15128"
related: []
---

## What happens

This token's permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- The [bytecode](https://etherscan.io/address/0x03a9aaecb644d7c52c50fb7b1c95103eb7bdcf52#code) recovers the permit signature, requires it to equal the owner, else reverts INVALID_SIGNATURE.
- One externally owned account, the contract's mpc, holds all of the [token's](https://etherscan.io/address/0x03a9aaecb644d7c52c50fb7b1c95103eb7bdcf52#code) supply above the 1,000-unit minimum liquidity.

## Reviewer notes

### Mechanism

Unverified bytecode, a UniswapV2-style pair named "SushiSwap LP Token" (SLP) with AnyswapV2 revert strings. permit (0xd505accf) builds the EIP-712 digest (0x1901 prefix, PERMIT_TYPEHASH 0x6e71edae...), STATICCALLs the ecrecover precompile with all gas (pc 5177-5178), then requires recovered != 0 and recovered == owner (pc 5209-5253), else reverts 'AnyswapV2: INVALID_SIGNATURE', then jumps to the internal approve (0x1538). approve (0x095ea7b3) sets msg.sender's allowance with no signature. skim(address,address,uint256) reverts 'AnyswapV2: FORBIDDEN' for any caller but mpc() (slot 5), an EOA (no code, nonce 11,326) that holds 50,457,903,246,171,455,425 of 50,457,903,246,171,456,425 units. The 1.1 WETH the contract holds is the operator's: the mpc owns all the liquidity and alone can skim. PUSH20/PUSH32 address constants: WETH 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2 (token0), 0x21be370d5312f44cb42ce377bc9b8a0cef1a4c83 (token1, no code on mainnet expected; it is the Fantom wFTM address), 0x20b73cb9bbb0b82b191d102327a92124a22222a7 (a 20-byte constant); the only key the signature path compares against is the permit's owner argument. Use: the dossier counts no call in the 90 days before the block (not backed by a check, so not on the card).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none; after the recovery it only compares with owner (pc 5209-5253).
- Ruled out: a fixed gas amount: the STATICCALL to the precompile passes GAS (pc 5177), so the change in price breaks nothing by itself.
- Ruled out: retirement: no act retires the address; mpc, an EOA with nonce 11,326, can still call skim, so the contract is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
