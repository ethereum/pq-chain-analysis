---
id: contract-07b3bb74-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose permit; approve stays
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder that moves to real code; approve still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3'
  code: bytecode
  code_url: https://etherscan.io/address/0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3#code
  copies: 2
  family: f33edbfa8cde61cf65ff54afbdfd6e4c
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Use approve instead of permit for any holder account before it moves to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3'
  fn: name()(string)
  is: Uniswap V2
  says: the token names itself Uniswap V2, a pool token
  for:
  - what
- id: ecrecover
  bytecode: '0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 permit typehash
  for:
  - what
- id: no1271
  bytecode: '0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: permit-ok
  call: '0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b0faeec753525b7f114f3dc628de794ef0fa64c9a60098dbd89df9b1c389df0a8522a89890d4964426a03c27ec77f3fcdae80fc892c027cbd812fadd918f8e31b'
  is: 0x
  says: a permit signed with ECDSA by the owner it names succeeds at the block, so the signed path is live
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b0faeec753525b7f114f3dc628de794ef0fa64c9a60098dbd89df9b1c389df0a8522a89890d4964426a03c27ec77f3fcdae80fc892c027cbd812fadd918f8e31b'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'the same signature for another named owner is refused: the recovered address must equal the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x23dfdaf227ee54d9596263775785bbbe9ea0917d'
  is: true
  says: the holder sets an allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: holder
  call: '0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23dfdaf227ee54d9596263775785bbbe9ea0917d'
  is: 110448087491363
  says: one account holds 110,448,087,491,363 units
  for:
  - evidence-2
  - whose
- id: supply
  call: '0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3'
  fn: totalSupply()(uint256)
  is: 110448087491363
  says: that is the whole supply
  for:
  - evidence-2
  - whose
- id: holder-eoa
  code: '0x23dfdaf227ee54d9596263775785bbbe9ea0917d'
  is: empty
  says: the holder is an account without code
  for:
  - whose
- id: holder-nonce
  nonce: '0x23dfdaf227ee54d9596263775785bbbe9ea0917d'
  is: 2462
  says: the holder has a nonce of 2,462
  for:
  - whose
- id: fee-owner
  call: '0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3'
  data: '0x69fe0e2d000000000000000000000000000000000000000000000000000000000000001e'
  from: '0x23dfdaf227ee54d9596263775785bbbe9ea0917d'
  is: 0x
  says: the holder may change the fee setting
  for:
  - whose
- id: fee-other
  call: '0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3'
  data: '0x69fe0e2d000000000000000000000000000000000000000000000000000000000000001e'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: FACTORY
  says: 'another caller is refused the same setting: the holder runs the contract'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-07b3bb74, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Uniswap V2-style pool token: permit uses ecrecover only, approve stays open; PQ-19 INFORMATIONAL,
    candidate on bytecode. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode permit calls ecrecover once with all gas and needs the result to equal owner; permit-ok and permit-bad simulate it, and approve works directly. No ERC-1271. whose operator is backed by the single holder EOA. PQ-19 INFORMATIONAL, a candidate on bytecode."
  claims: "388670b1ac1d6c2d991eda9303f2085c4cab5c0d2cc1622e42de0916b02962dd"
related: []
---

## What happens

This Uniswap V2-style pool token lets a holder approve a spender by a permit signed with ECDSA, or by calling approve directly. A holder whose account takes real code loses the permit; approve keeps working, and so does permit under an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3#code) accepts a valid ECDSA signature and reverts with INVALID_SIGNATURE when the signer is not the owner named.
- [approve](https://etherscan.io/address/0x07b3bb74eb544c54f9e1c1d421cdc32f87194af3#code) succeeds without a signature when called by the account that holds the whole supply.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) checks the deadline, builds the EIP-712 digest from the stored domain separator and the standard permit typehash with the owner's nonce, and calls the ecrecover precompile once, forwarding all remaining gas (PUSH1 1, GAS, STATICCALL). The recovered address must be non-zero and equal the owner named in the call, else it reverts with UniswapV2: INVALID_SIGNATURE; then it sets the allowance. There is no ERC-1271 path and no code-size branch. approve (0x095ea7b3) sets the same allowance for msg.sender without a signature. At the block a simulated permit signed by a fresh key succeeds, so the path is live. The whole supply of 110,448,087,491,363 units sits with one externally owned account (no code, a nonce of 2,462), which is also the only caller allowed by the FACTORY-gated settings such as setFee.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a fixed gas amount: the only ecrecover call forwards all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a proxy: the scaffold read no proxy slots and no DELEGATECALL; this address runs its own code.
- Ruled out: a signature another party relies on later: permit is checked and used in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
