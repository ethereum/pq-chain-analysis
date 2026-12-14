---
id: contract-10a42939-signed-shortcut-lost
format: 2
title: LP token permit stops working for a holder whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost when the holder takes real code; a direct approve sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10a4293985ec8c452170abc197c9314a1f5ebc19'
  code: bytecode
  code_url: https://etherscan.io/address/0x10a4293985ec8c452170abc197c9314a1f5ebc19#code
  copies: 3
  family: 33a0b747c25e7444e6fc1326402f8a28
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit once the holder account takes real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: bytecode
checks:
- id: permit-sig
  call: '0x10a4293985ec8c452170abc197c9314a1f5ebc19'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000003'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'permit with a signature that does not recover the named owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  call: '0x10a4293985ec8c452170abc197c9314a1f5ebc19'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: PERMIT_TYPEHASH returns the EIP-2612 permit type hash
  for:
  - what
- id: sig-string
  bytecode: '0x10a4293985ec8c452170abc197c9314a1f5ebc19'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the runtime code holds the revert text UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: no-1271
  selector: '0x10a4293985ec8c452170abc197c9314a1f5ebc19'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the runtime code
  for:
  - evidence-1
- id: approve-direct
  call: '0x10a4293985ec8c452170abc197c9314a1f5ebc19'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000003'
  is: true
  says: approve called directly by an arbitrary account returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x10a4293985ec8c452170abc197c9314a1f5ebc19'
  fn: totalSupply()(uint256)
  is: '1414213562373095048801'
  says: the LP token supply is 1,414,213,562,373,095,048,801 units
  for:
  - what
- id: holder-balance
  call: '0x10a4293985ec8c452170abc197c9314a1f5ebc19'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9e1890a15756611d1775e4ec7078e1c80ce675ca'
  is: '1414213562373095047801'
  says: 0x9e1890a15756611d1775e4ec7078e1c80ce675ca holds 1,414,213,562,373,095,047,801 LP units
  for:
  - what
- id: zero-balance
  call: '0x10a4293985ec8c452170abc197c9314a1f5ebc19'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds 1,000 LP units
  for:
  - what
- id: holder-code
  code: '0x9e1890a15756611d1775e4ec7078e1c80ce675ca'
  is: empty
  says: 0x9e1890a15756611d1775e4ec7078e1c80ce675ca has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10a42939, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: UniswapV2-style LP token permit is ECDSA-only, approve open. The
    refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2667dbb84120ade76c5d155920c75a588e013b99c72817bca8b65d462427f14e"
related: []
---

## What happens

This pool's LP token sets an allowance by an ECDSA-signed permit or by a direct approve call. Permit can still be called and reaches its signature check. One account without real code holds all LP tokens but 1,000 at the zero address. If it takes real code, its permits fail; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x10a4293985ec8c452170abc197c9314a1f5ebc19#code) reverts with "UniswapV2: INVALID_SIGNATURE" on a signature that does not recover the named owner.
- [approve](https://etherscan.io/address/0x10a4293985ec8c452170abc197c9314a1f5ebc19#code) succeeds when any account calls it directly, with no signature.

## Reviewer notes

### Mechanism

The code is unverified; its selectors and strings match a Uniswap V2 pair's ERC-20 part, plus four extra functions. permit (0xd505accf) checks the deadline, builds the EIP-712 digest with the standard PERMIT_TYPEHASH, recovers the signer with the ecrecover precompile and reverts with UniswapV2: INVALID_SIGNATURE unless the result is non-zero and equals the owner named in the call; it then writes the allowance and emits Approval. approve (0x095ea7b3) writes the same allowance for msg.sender with no signature. The contract never calls isValidSignature, so a holder whose account takes real code cannot use permit; an EIP-7702 delegation still recovers. The LP supply is 1,414,213,562,373,095,048,801 units: 1,000 at the zero address and the rest at 0x9e1890a15756611d1775e4ec7078e1c80ce675ca, an account with no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the isValidSignature(bytes32,bytes) selector is absent from the code.
- Ruled out: a break with nobody migrating: permit forwards the recovery through the precompile with no fixed gas amount seen in the scan (ec_gas_const empty), and the dossier lists no replays.
- Ruled out: a Uniswap V2 factory pair: factory() returns 0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f, but its getPair for 0x195ca3f9decef78a1f479f9de1297d6357284397 and WETH returns the zero address at the block; the card does not call it a Uniswap pair.
- Ruled out: other copies of this code (2 more addresses in the family) are not this card's; their holders and state were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
