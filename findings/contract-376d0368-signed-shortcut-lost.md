---
id: contract-376d0368-signed-shortcut-lost
format: 2
title: Test token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account takes real code can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x376d0368863e76059a789406a0fbeb3ac3c1417a'
  code: bytecode
  code_url: https://etherscan.io/address/0x376d0368863e76059a789406a0fbeb3ac3c1417a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x69790b93f4f5d5596140bf16669c5a8e36355800'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x376d0368863e76059a789406a0fbeb3ac3c1417a'
  has: 60208060805f60015afa93853d5103
  says: permit calls the ecrecover precompile with all gas and subtracts the recovered word from the holder to decide
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x376d0368863e76059a789406a0fbeb3ac3c1417a'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: permit-live
  call: '0x376d0368863e76059a789406a0fbeb3ac3c1417a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xeda03592fc94bb8f68bbd518ba6e6d223e3248ec'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0xddafbaef'
  says: a permit with a future deadline reaches the signature check and fails only on the bad signature (InvalidPermit)
  for:
  - what
- id: name
  call: '0x376d0368863e76059a789406a0fbeb3ac3c1417a'
  fn: name()(string)
  is: Test
  says: the token is named Test
  for:
  - what
- id: approve
  call: '0x376d0368863e76059a789406a0fbeb3ac3c1417a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0xd7178ef23eafd86767bb9b1747208aa8a71ebd18'
  is: true
  says: a holder can approve a spender directly, with no signature
  for:
  - action
  - justification
  - what
- id: swap
  logs: '0x376d0368863e76059a789406a0fbeb3ac3c1417a'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25835236
  to: 25835236
  count: 2
  says: the token moved in two transfers in block 25,835,236 (2026-08-25)
  for:
  - what
- id: pool
  call: '0x376d0368863e76059a789406a0fbeb3ac3c1417a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: '498862263429243842096'
  says: the Uniswap v4 pool manager holds about 498.9 of the tokens
  for:
  - evidence-2
  - whose
- id: supply
  call: '0x376d0368863e76059a789406a0fbeb3ac3c1417a'
  fn: totalSupply()(uint256)
  is: '500000000000000000000'
  says: the supply is 500 tokens
  for:
  - evidence-2
- id: owner-bal
  call: '0x376d0368863e76059a789406a0fbeb3ac3c1417a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x69790b93f4f5d5596140bf16669c5a8e36355800'
  is: '238133986832855373'
  says: the owner holds only about 0.24 tokens; the rest is users' and the pool's
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-376d0368, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or relayed call with no ERC-1271 path, direct approve
    or call open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b1656b81c1984ae4fda55bc016942e31d55f3ab9e44caa17d4972418a2df8d02"
related: []
---

## What happens

This Test token lets a holder approve a spender with an ECDSA-signed permit, and permit is open. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. A direct approve still works. Its tokens still trade: a swap moved them on 2026-08-25.

## Evidence

- The [contract's code](https://etherscan.io/address/0x376d0368863e76059a789406a0fbeb3ac3c1417a#code) recovers the permit signer with ECDSA and reverts unless it is the holder.
- Most of the supply sits in the [Uniswap v4 pool manager](https://etherscan.io/address/0x000000000004444c5dc75cb358380d2e3de08a90).

## Reviewer notes

### Mechanism

Unverified code (Solady-style ERC-20 with permit). permit (0xd505accf) checks the deadline (PermitExpired 0x1a15a3cc), builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL), compares the returned word with the owner argument and reverts with InvalidPermit (0xddafbaef) on a mismatch; on a match it bumps the nonce and writes the allowance. It is the only STATICCALL in the code and there is no ERC-1271 selector, so a holder with real code is never asked. approve (0x095ea7b3) sets the same allowance from msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code and the recovery is the only STATICCALL.
- Ruled out: a fixed gas amount: the recovery forwards GAS, so the 6,100-gas price does not break it by itself.
- Ruled out: a closed path: a permit call with a future deadline and a junk signature reaches the signature check and reverts with InvalidPermit at the block, so no pause stops it first.
- Ruled out: Permit2: the code gives the canonical Permit2 an unlimited allowance; Permit2's own signature checks are another contract's row.
- Ruled out: value held: the address holds no ETH and none of its own tokens; the supply is held by the Uniswap v4 pool manager and holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
