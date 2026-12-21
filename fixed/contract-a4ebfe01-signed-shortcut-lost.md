---
id: contract-a4ebfe01-signed-shortcut-lost
format: 2
title: AllArk pool token holders lose permit once their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder who moves to real code; approve by a direct call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4ebfe012ff1d2946baa7d1bf6bfd347442e5a88'
  code: bytecode
  code_url: https://etherscan.io/address/0xa4ebfe012ff1d2946baa7d1bf6bfd347442e5a88#code
  copies: 3
  family: 4b292aaaa06d8c96873d8b58c74a3b0e
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Call approve directly instead of signing a permit for any holder account that moves to real code.
evidence_level: bytecode
checks:
- id: token0
  call: '0xa4ebfe012ff1d2946baa7d1bf6bfd347442e5a88'
  fn: token0()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: the pool's first token is DAI
  for:
  - what
- id: token1
  call: '0xa4ebfe012ff1d2946baa7d1bf6bfd347442e5a88'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: factory
  call: '0x80105b26c6c9247c4c2ff01d182bc2819aa15496'
  fn: getPair(address,address)(address)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0xa4ebfe012ff1d2946baa7d1bf6bfd347442e5a88'
  says: the factory lists this address as its DAI/WETH pool
  for:
  - notes
- id: permit-ok
  call: '0xa4ebfe012ff1d2946baa7d1bf6bfd347442e5a88'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c115995fb714b7fd3b010efd71642aeddbafac47c09d1daa581f28461266aeb7c64a9c54adf20876d216d6980cc262dea92ed372b99825e90d995a750655022f7'
  is: 0x
  says: a permit signed with ECDSA by the owner's key is accepted at the block
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0xa4ebfe012ff1d2946baa7d1bf6bfd347442e5a88'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c115995fb714b7fd3b010efd71642aeddbafac47c09d1daa581f28461266aeb7c64a9c54adf20876d216d6980cc262dea92ed372b99825e90d995a750655022f7'
  reverts_with: 'AllArk: INVALID_SIGNATURE'
  says: the same signature for another owner is refused
  for:
  - evidence-1
- id: cmp
  bytecode: '0xa4ebfe012ff1d2946baa7d1bf6bfd347442e5a88'
  has: 6001600160a01b0381161580159061166d5750886001600160a01b0316816001600160a01b0316145b6116ba576040805162461bcd60e51b8152602060048201526019602482015278416c6c41726b3a20494e56414c49445f5349474e415455524560381b604482015290519081900360640190fd5b6116c5898989611c4356
  says: permit requires the recovered address to be non-zero and equal to the owner, else reverts INVALID_SIGNATURE,
    then approves
  for:
  - evidence-1
  - justification
  - what
- id: gas
  bytecode: '0xa4ebfe012ff1d2946baa7d1bf6bfd347442e5a88'
  has: 855afa158015611637573d6000803e3d6000fd
  says: the recovery staticcall forwards all remaining gas
  for:
  - notes
- id: approve
  bytecode: '0xa4ebfe012ff1d2946baa7d1bf6bfd347442e5a88'
  has: 6000610b02338484611c43
  says: approve calls the internal approve with the caller as owner, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xa4ebfe012ff1d2946baa7d1bf6bfd347442e5a88'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a4ebfe01, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2-style AllArk (ARK) DAI/WETH pair; read from bytecode, so the card stays
    a candidate. permit accepts only an ECDSA signature from the named owner (read-only calls show the owner''s
    signature accepted and another owner''s refused with AllArk: INVALID_SIGNATURE), forwards all gas, has no ERC-1271
    path; approve stays open. A signed shortcut only: PQ-19, re-rated LOW to INFORMATIONAL. Fix: holders moving
    to real code approve directly. Author and refuter agree; no correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires recovered == owner (cmp; permit-ok/permit-bad calls) with no ERC-1271 selector, and approve calls _approve with CALLER (approve check); name/symbol read AllArk/ARK"
  claims: "8b68c50705314196d7565ee4ed4cfe92c75aaeff907ec52ce8ccbf8fb8d92246"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a permit signed by the owner's key succeeds while the same signature for another owner reverts AllArk: INVALID_SIGNATURE (permit-ok, permit-bad, cmp); approve takes the caller with no signature; no ERC-1271 selector"
  claims: "8b68c50705314196d7565ee4ed4cfe92c75aaeff907ec52ce8ccbf8fb8d92246"
related: []
---

## What happens

AllArk (ARK) is the liquidity token of a DAI/WETH pool; a holder approves a spender by calling approve or by an ECDSA-signed permit. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa4ebfe012ff1d2946baa7d1bf6bfd347442e5a88#code) recovers the signer with ECDSA and reverts with AllArk: INVALID_SIGNATURE unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0xa4ebfe012ff1d2946baa7d1bf6bfd347442e5a88#code) sets the caller's own allowance and takes no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair code renamed AllArk. permit (0xd505accf) requires deadline >= block.timestamp (AllArk: EXPIRED), builds the EIP-712 digest from DOMAIN_SEPARATOR and the permit typehash with the owner's nonce, staticcalls the ecrecover precompile with all remaining gas (GAS before STATICCALL at 0x1625), and requires recovered != 0 and recovered == owner, else AllArk: INVALID_SIGNATURE (0x1645-0x16b9); then it jumps to the internal _approve at 0x1c43. approve (0x095ea7b3) calls the same _approve with CALLER as owner (0xaf5-0xb01). An eth_call at the block with a permit signed by private key 1 for its address succeeds, and the same signature with another owner reverts with INVALID_SIGNATURE. No ERC-1271 selector and no other signer check. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it; approve from the account itself still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: erc1271: the runtime code has no isValidSignature selector, and permit only compares the recovered address with the owner (0x1645-0x166c).
- Ruled out: unused-implementation: the address is initialized (token0 DAI, token1 WETH) and its factory 0x80105b26c6c9247c4c2ff01d182bc2819aa15496 returns it from getPair(DAI, WETH).
- Ruled out: breaks-by-itself: the recovery forwards all remaining gas (GAS then STATICCALL), so the higher precompile price fixes no gas amount here.
- Ruled out: path-closed: the code has no pause; permit is open at the block (a signed permit succeeds in an eth_call).
- Ruled out: copies: the study counts 3 addresses with this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
