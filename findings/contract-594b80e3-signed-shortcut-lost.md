---
id: contract-594b80e3-signed-shortcut-lost
format: 2
title: Crypto Mine LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x594b80e32fe4769e351369afcfff7ab33ff742ba'
  code: bytecode
  code_url: https://etherscan.io/address/0x594b80e32fe4769e351369afcfff7ab33ff742ba#code
  copies: 4
  family: 5308877a14fc70de948d50b05c8a9b34
  upgradeable: 'no'
value:
  usd: 41
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call, not by a signed
  permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x594b80e32fe4769e351369afcfff7ab33ff742ba'
  fn: name()(string)
  args: []
  is: Crypto Mine
  says: the LP token's name is Crypto Mine
  for:
  - what
- id: t0
  call: '0x594b80e32fe4769e351369afcfff7ab33ff742ba'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: t1
  call: '0x594b80e32fe4769e351369afcfff7ab33ff742ba'
  fn: token1()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is USDT
  for:
  - what
- id: supply
  call: '0x594b80e32fe4769e351369afcfff7ab33ff742ba'
  fn: totalSupply()(uint256)
  args: []
  is: '479583152331'
  says: LP tokens exist at the block
  for:
  - what
- id: permit-sel
  selector: '0x594b80e32fe4769e351369afcfff7ab33ff742ba'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x594b80e32fe4769e351369afcfff7ab33ff742ba'
  fn: approve(address,uint256)
  says: the code has approve, the direct path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-err
  bytecode: '0x594b80e32fe4769e351369afcfff7ab33ff742ba'
  has: 43727970746f204d696e653a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text Crypto Mine: INVALID_SIGNATURE of permit''s recovered-owner check'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x594b80e32fe4769e351369afcfff7ab33ff742ba'
  has: 855afa1580156119b1573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b03811615
  says: the recovery staticcall forwards all gas and the result must be non-zero
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x594b80e32fe4769e351369afcfff7ab33ff742ba'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x594b80e32fe4769e351369afcfff7ab33ff742ba'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: live
  call: '0x594b80e32fe4769e351369afcfff7ab33ff742ba'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'Crypto Mine: INVALID_SIGNATURE'
  says: 'with a future deadline, permit reaches the signature check: no pause or flag stops it'
  for:
  - evidence-1
  - what
- id: expired
  call: '0x594b80e32fe4769e351369afcfff7ab33ff742ba'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '1'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'Crypto Mine: EXPIRED'
  says: the only guard before the signature is the caller's own deadline
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-594b80e3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-19; permit live beside approve.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ECDSA-only owner check (INVALID_SIGNATURE, no 1271) is live at the block per the junk-sig call; approve from any caller returns true on the node, so the direct path remains"
  claims: "3bce705bbdf7d79592aa227a42e2509a48c926c8416eca96d1e57cf3322e6c55"
related: []
---

## What happens

This unverified Uniswap V2-style WETH/USDT pair, with LP tokens in circulation, lets an LP holder approve a spender by a signed permit or by a direct approve call. Permit has no pause, only a deadline. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x594b80e32fe4769e351369afcfff7ab33ff742ba#code): permit recovers the signer with ECDSA and reverts with INVALID_SIGNATURE unless it is the holder; approve needs no signature.

## Reviewer notes

### Mechanism

The code is a Uniswap V2 pair fork (token name Crypto Mine, symbol CM; extra feeOwner/setFeeOwner and initialize(address,address,address)). permit (d505accf) reverts with Crypto Mine: EXPIRED past the deadline, builds the EIP-712 digest (0x1901 prefix), calls the ecrecover precompile forwarding all gas (DUP6 GAS STATICCALL, no constant), and requires the recovered address to be non-zero and equal to the owner argument, else Crypto Mine: INVALID_SIGNATURE. No ERC-1271 selector is in the code. approve (095ea7b3) sets the caller's allowance directly. A permit call with a future deadline and a junk signature reaches the signature check at the block, so no flag or pause guards it. Under EIP-8151 an owner whose account has real code recovers nothing, so permit fails for it; approve remains.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: fixed gas for ecrecover: the staticcall forwards GAS, no constant.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a pause or switch on permit: a call with a future deadline and a junk signature reverts at the signature check, not earlier.
- Ruled out: an unused address: totalSupply is 479,583,152,331 base units and the dossier counts 21 calling transactions in 90 days.
- Ruled out: a replay or recoveries: none in the dossier; 3 more addresses run this code and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
