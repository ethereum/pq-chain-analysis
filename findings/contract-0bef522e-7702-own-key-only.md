---
id: contract-0bef522e-7702-own-key-only
format: 2
title: This account's funds lock if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bef522e493236a650217208528f70ab0dcb65b5'
  code: bytecode
  code_url: https://etherscan.io/address/0x0bef522e493236a650217208528f70ab0dcb65b5#code
  copies: 12
  family: '0x05741edac05541a4c61615845bd0a47ecf76b4b6835b47fde904229b58a7a086'
value:
  usd: 407
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x0bef522e493236a650217208528f70ab0dcb65b5'
  is: delegation
  target: '0x577add4329e965f12eb5e2f8e172649ec3edad80'
  says: the account's code is an EIP-7702 delegation to 0x577add4329e965f12eb5e2f8e172649ec3edad80
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ec
  bytecode: '0x577add4329e965f12eb5e2f8e172649ec3edad80'
  has: 40830152606082015282805260015afa1561127d
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x577add4329e965f12eb5e2f8e172649ec3edad80'
  has: ffffffffffff309116036106b057
  says: the recovered address is masked and compared with ADDRESS; a mismatch jumps to a revert
  for:
  - action
  - evidence-1
  - what
  - whose
- id: sigother
  call: '0x0bef522e493236a650217208528f70ab0dcb65b5'
  data: '0x9e8f555700000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000b700000000000000000000000000000000000000000000000000000000773594000000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413d285c87bcd0b81f4b3ebf2a8d35b63f2e552d97f9055ba0d3b4bd73f3a2912c4ef51d4f0492cc0335ad0555f14eba05796629602240d5d5dc29c3ce817cad951c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x815e1d64'
  says: a valid signature by another key is refused (InvalidSigner)
  for:
  - what
- id: stranger
  call: '0x0bef522e493236a650217208528f70ab0dcb65b5'
  data: '0x9e8f555700000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000b700000000000000000000000000000000000000000000000000000000773594000000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413d285c87bcd0b81f4b3ebf2a8d35b63f2e552d97f9055ba0d3b4bd73f3a2912c4ef51d4f0492cc0335ad0555f14eba05796629602240d5d5dc29c3ce817cad951c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x76ed1ed9'
  says: a caller other than the executor named in the signed data is refused
  for:
  - notes
- id: expired
  call: '0x0bef522e493236a650217208528f70ab0dcb65b5'
  data: '0x9e8f555700000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000b700000000000000000000000000000000000000000000000000000000000000010000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418eb400fbd27db3c41178327eda2f156cb907d5f460ad52268ab3017f74fd1b542ee6129f3a9e5858100ed193a6f8f6f0f00604ab81f9bbef3dbf680840e3b4001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0xf80dbaea'
  says: a call after the signed deadline is refused (Expired)
  for:
  - notes
- id: origin
  call: '0x0bef522e493236a650217208528f70ab0dcb65b5'
  data: '0x9e8f555700000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000b700000000000000000000000000000000000000000000000000000000773594000000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c09f3647f8a86005f4a7baa13659e360d45613c5e422f633b7c34973326df1837d7871cbfa6b633330b5db5ef2e58f0ccfef3bea9de36bcd68410cfe178ef7e41c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x2dbbeb30'
  says: a transaction whose origin is not the signed origin is refused
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0bef522e493236a650217208528f70ab0dcb65b5'
  is: '223947925723664297'
  says: the account holds 0.2239 ETH
  for:
  - evidence-2
  - what
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0bef522e493236a650217208528f70ab0dcb65b5'
  is: '1449117184168816'
  says: the account holds 0.001449 WETH
  for:
  - evidence-2
  - what
  - whose
- id: nonce
  nonce: '0x0bef522e493236a650217208528f70ab0dcb65b5'
  is: 201
  says: the account's nonce is 201
  for:
  - evidence-2
- id: wnonce
  call: '0x0bef522e493236a650217208528f70ab0dcb65b5'
  fn: nonce()(uint256)
  is: '183'
  says: the delegate's stored nonce for this account is 183
  for:
  - notes
- id: noerc1271
  selector: '0x577add4329e965f12eb5e2f8e172649ec3edad80'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the delegate has no ERC-1271 entry point (0x1626ba7e absent)
  for:
  - notes
- id: noerc1271old
  selector: '0x577add4329e965f12eb5e2f8e172649ec3edad80'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the delegate has no legacy ERC-1271 entry point (0x20c13b0b absent)
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0bef522e, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-168, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified EIP-7702 delegate 0x577add43 (4,768 bytes, AuraWalletExecutor): execute(Call[],uint256,uint256,address,address,bytes)
    recovers the EIP-712 digest with ecrecover forwarding all gas and requires the recovered address to equal ADDRESS
    (the account itself), with msg.sender the signed executor and tx.origin the signed origin; no stored key, no
    ERC-1271 selector, no TSTORE. PQ-20 migration notice, INFORMATIONAL, funds-locked: the account holds 0.2239
    ETH and 0.001449 WETH ($407), and if it takes this logic as real code its own key recovers nothing and EIP-3607
    stops it sending. Keep the delegation or move to logic with another key. Refuter agreed; candidate (bytecode).'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm the 7702 delegation, ecrecover compared with ADDRESS, another key refused, no ERC-1271, nonces 201/183, held ETH and WETH, and EIP-8151/EIP-3607 refs; no other finding."
  claims: "ec58be9407dfd4ec98d8afd54aef6357daea5ed01665dbd124c413d5cf691376"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and compares the result with the account's own address. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x577add4329e965f12eb5e2f8e172649ec3edad80#code) recovers a signature with the ecrecover precompile and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0x0bef522e493236a650217208528f70ab0dcb65b5) delegates to this code, has nonce 201 and holds 0.2239 ETH and 0.001449 WETH.

## Reviewer notes

### Mechanism

The account's code is the 23-byte EIP-7702 delegation indicator to 0x577add4329e965f12eb5e2f8e172649ec3edad80 (4,768 bytes, unverified). Its only state-changing entry point is 0x9e8f5557, execute(Call[] calls,uint256 nonce,uint256 deadline,address executor,address origin,bytes sig). It checks the deadline, that msg.sender is the signed executor and tx.origin the signed origin, then recovers the EIP-712 digest (domain name AuraWalletExecutor, version 1, chainId 1, verifyingContract this account) with the ecrecover precompile, forwarding all gas, and requires the recovered address to equal ADDRESS, the account itself; a mismatch reverts InvalidSigner. It then requires and increments a stored nonce (slot 0xcd375bbe..., 183 at the block) and runs each call. The other selectors are views (eip712Domain, nonce) and token receiver callbacks; no ERC-1271 selector exists. Under EIP-8151 an EIP-7702 delegation still recovers; if the account takes this logic as real code, ecrecover returns nothing for it and EIP-3607 stops it sending transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks-by-itself: no fixed gas amount; the STATICCALL to the precompile forwards GAS, and as a delegation the account still recovers under EIP-8151.
- Ruled out: no ERC-1271 path or code-size branch: selectors 0x1626ba7e and 0x20c13b0b are absent and the dispatcher holds only 0x9e8f5557, 0x84b0196e, 0xaffed0e0, 0x150b7a02, 0xbc197c81 and 0xf23a6e61.
- Ruled out: no direct path: a caller other than the signed executor reverts UnauthorizedExecutor (0x76ed1ed9); a valid signature from another key reverts InvalidSigner (0x815e1d64); the msg.sender == address(this) branch is reached only from a signed execute, as the code has a single CALL, in execute's call loop.
- Ruled out: no vouch: the runtime code has no TSTORE opcode, so this logic never writes the amended text's transient-storage vouch.
- Ruled out: in use: account nonce 201 and the delegate's stored nonce 183 at the block; holds 0.2239 ETH and 0.001449 WETH. Other accounts delegating to the same code are separate rows; 0x4f09c527ddfe4eea3d96c1a44ca23acf7c0c996a has no code at this block (its card is at a later block).

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 12, every account on the delegate at block 26,590,000 (#3670).
