---
id: contract-79906a5a-signed-shortcut-lost
format: 2
title: Holders of this HVT/WETH pool token lose permit if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only permit, an ECDSA signature, stops for a holder whose account takes real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  code: bytecode
  code_url: https://etherscan.io/address/0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6#code
  copies: 2
  family: baa27372b2bfa3ec3c171feccf1ed473
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit for this pool token before moving the holding account to real code.
evidence_level: bytecode
checks:
- id: factory
  call: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: the contract names the Uniswap V2 factory as its factory
  for:
  - what
- id: token0
  call: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  fn: token0()(address)
  is: '0x8c64d6035b1d2b32db83d053962f76d707c206ef'
  says: token0 is HVT
  for:
  - what
- id: token1
  call: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH
  for:
  - what
- id: hvt-sym
  call: '0x8c64d6035b1d2b32db83d053962f76d707c206ef'
  fn: symbol()(string)
  is: HVT
  says: token0's symbol is HVT
  for:
  - what
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0x8c64d6035b1d2b32db83d053962f76d707c206ef'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x0000000000000000000000000000000000000000'
  says: the Uniswap V2 factory lists no pair for HVT and WETH, so this address is not its pair
  for:
  - what
- id: permit-ok
  call: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x728ee5d09ca82cc3eb75fe0cba43d400c41872c8b202c10d04830eacefff30fe'
  - '0x6de793ca4a3b2c99d1c73936a737e2770a54ff4bede3992f2c065e15a34f9ec8'
  is: []
  says: a permit signed with ECDSA by a fresh key (private key 1) passes at the block
  for:
  - action
  - justification
  - what
- id: bad-sig
  call: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x1111111111111111111111111111111111111111'
  - 2
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x728ee5d09ca82cc3eb75fe0cba43d400c41872c8b202c10d04830eacefff30fe'
  - '0x6de793ca4a3b2c99d1c73936a737e2770a54ff4bede3992f2c065e15a34f9ec8'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'the same signature for another value is refused: the recovered address must be the owner'
  for:
  - evidence-1
  - justification
  - what
- id: permit-paused
  call: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x728ee5d09ca82cc3eb75fe0cba43d400c41872c8b202c10d04830eacefff30fe'
  - '0x6de793ca4a3b2c99d1c73936a737e2770a54ff4bede3992f2c065e15a34f9ec8'
  is: []
  override:
    '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: permit still passes with the pause flag (slot 16) set
  for:
  - what
- id: paused
  storage: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  slot: 16
  is: 0
  says: the pause flag that togglePaused flips is 0 at the block
  for:
  - what
- id: toggle-owner
  call: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  data: '0x36566f06'
  from: '0xefcd8917970c07907a2dc75b0ab16f955e8ac13c'
  is: 0x
  says: togglePaused runs when the owner in slot 5 calls it
  for:
  - what
- id: toggle-other
  call: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  data: '0x36566f06'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: togglePaused reverts for any other caller
  for:
  - what
- id: approve-ok
  call: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0xefcd8917970c07907a2dc75b0ab16f955e8ac13c'
  is: true
  says: a holder can set an allowance by calling approve directly, with no signature
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder with code through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  has: 5afa1580156122ff
  says: permit's staticcall for the recovery, followed by the owner comparison and the INVALID_SIGNATURE revert
  for:
  - evidence-1
- id: invsig-text
  bytecode: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text UniswapV2: INVALID_SIGNATURE'
  for:
  - notes
- id: owner-slot
  storage: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  slot: 5
  is: '0x000000000000000000000000efcd8917970c07907a2dc75b0ab16f955e8ac13c'
  says: slot 5, which togglePaused compares with the caller, holds 0xefcd…c13c
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0xefcd8917970c07907a2dc75b0ab16f955e8ac13c'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: owner-lp
  call: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xefcd8917970c07907a2dc75b0ab16f955e8ac13c'
  is: '999999999999999999000'
  says: the owner holds all pool tokens but 1,000 units
  for:
  - evidence-2
- id: zero-lp
  call: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the remaining 1,000 units
  for:
  - evidence-2
- id: supply
  call: '0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: the pool token's supply is 1,000 tokens of 18 decimals
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-79906a5a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified HVT/WETH pool token (not Uniswap''s listed pair): permit accepts only ECDSA, no ERC-1271;
    a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live (the
    owner''s pause gates only swap). Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok, bad-sig and no1271 show a live ECDSA-only permit beside approve-ok; togglePaused (pc 0x12a6) flips slot 16, and permit-paused passes with it set"
  claims: "0496aa45106b7e7c634695c40cf1e41e4246e7ba8e4f18df4acc4939c43b2654"
related: []
---

## What happens

This HVT/WETH pool token names Uniswap V2's factory, which does not list it. Holders approve by ECDSA signature (permit) or by calling approve; permit is live, and the owner's pause does not stop it. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x79906a5a94cc4a2e1281ba61f1b69b927cea49c6#code) reverts permit with "UniswapV2: INVALID_SIGNATURE" unless the recovered address is the holder named in the call; it has no ERC-1271 call.
- Its owner [account](https://etherscan.io/address/0xefcd8917970c07907a2dc75b0ab16f955e8ac13c) holds 999.999999999999999 of the 1,000 pool tokens; the zero address holds the rest.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) builds the EIP-712 digest from the stored domain separator and the permit typehash, recovers it with ecrecover, and reverts with UniswapV2: INVALID_SIGNATURE unless the result is non-zero and equals the owner argument; it then sets the allowance. A valid ECDSA signature from a fresh key passes at the block; the same signature for another value reverts. approve sets the allowance for the caller with no signature. Slot 5 holds the owner, which alone can call togglePaused (0x36566f06); the pause flag in slot 16 is 0, and permit still passes with it set to 1.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a pause that closes permit: togglePaused flips slot 16, which is 0 at the block, and permit passes with slot 16 set to 1.
- Ruled out: a holder already with code: the owner account that holds the pool tokens has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
