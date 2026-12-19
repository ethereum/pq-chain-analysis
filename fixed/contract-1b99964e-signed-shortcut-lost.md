---
id: contract-1b99964e-signed-shortcut-lost
format: 2
title: Permit-based gasless swaps stop for users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a user who moves its account to real code loses the permit-based gasless swap; nothing is held
  here.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b99964e61ae48fe6a386ba8e20d9565ab445530'
  code: decompiled
  code_url: code/0x6c5b33608d9e67448af6da33487fc99c50055202ffb563459b23f4d5adf17bd4.sol
  copies: 7
  family: a42002d3eaee1e34949df90a16ca7408
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to swap without this relayer before moving their accounts to real code, or accept ERC-1271 signatures.
evidence_level: bytecode
checks:
- id: name
  bytecode: '0x1b99964e61ae48fe6a386ba8e20d9565ab445530'
  has: 4c42534761736c657373
  says: the code holds the EIP-712 domain name LBSGasless
  for:
  - what
- id: recover
  bytecode: '0x1b99964e61ae48fe6a386ba8e20d9565ab445530'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x1b99964e61ae48fe6a386ba8e20d9565ab445530'
  has: 6001600160a01b03166001600160a01b0390911603610d2a57
  says: the recovered address is compared with the user and a mismatch jumps to the InvalidSwapSignature revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x1b99964e61ae48fe6a386ba8e20d9565ab445530'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: relayers
  call: '0x1b99964e61ae48fe6a386ba8e20d9565ab445530'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  is: 2
  says: two accounts hold the relayer role
  for:
  - what
- id: paused
  call: '0x1b99964e61ae48fe6a386ba8e20d9565ab445530'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1b99964e61ae48fe6a386ba8e20d9565ab445530'
  is: 0
  says: the contract holds no ETH
  for:
  - justification
  - what
- id: good-sig
  call: '0x1b99964e61ae48fe6a386ba8e20d9565ab445530'
  from: '0x23ef604850b11edc2bd0ef02c0981082c1a52431'
  data: '0x84e156f500000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000011110000000000000000000000000000000000000000000000000000000000002222000000000000000000000000000000000000000000000000000000000000001c885729981af0fc79303570e41c236af4cdf83090a0b38e263bea14bd218012271a8d0e9f95df32ea18862ce233a166c3bec3474a59dad0f4ce8ce7879c67f5e800000000000000000000000078f63fe16c83728c16c0ae44b0c19d7dd105c215000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000504e4fbab7bc2962b361e3730b965e61f289d0cc00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000ee00000000000000000000000000000000000000000000000000000000000000ff0000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECRecover: invalid signature'
  says: a swap signed by the named user passes the contract's check and reaches USDC's permit for that user (whose
    fake permit signature then fails)
  for:
  - evidence-2
  - what
  - whose
- id: bad-sig
  call: '0x1b99964e61ae48fe6a386ba8e20d9565ab445530'
  from: '0x23ef604850b11edc2bd0ef02c0981082c1a52431'
  data: '0x84e156f500000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000011110000000000000000000000000000000000000000000000000000000000002222000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000078f63fe16c83728c16c0ae44b0c19d7dd105c215000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000504e4fbab7bc2962b361e3730b965e61f289d0cc00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000ee00000000000000000000000000000000000000000000000000000000000000ff0000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x06a0cf4a'
  says: the same swap with a wrong signature reverts InvalidSwapSignature
  for:
  - evidence-2
  - what
- id: sel-27a1
  bytecode: '0x1b99964e61ae48fe6a386ba8e20d9565ab445530'
  has: 6327a13a06
  says: the second relayer swap function is in the dispatcher
  for:
  - what
- id: twa-call
  bytecode: '0x1b99964e61ae48fe6a386ba8e20d9565ab445530'
  has: 6371f70b0760e11b81526001600160a01b03929092166004830152306024830152
  says: the code builds a transferWithAuthorization(from, this, ...) call (0x71f70b07<<1 = 0xe3ee160e) to the token
  for:
  - what
- id: usdc-impl
  storage: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x00000000000000000000000043506849d7c04f9138d1a2050bbf3a0c054402dd'
  says: USDC's implementation at the block
  for:
  - what
- id: usdc-sigchecker
  bytecode: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  has: 73800c32eaa2a6c93cf4cb51794450ed77fbfbb172636ccea652
  says: USDC's implementation checks signatures through library 0x800c32ea... isValidSignatureNow(address,bytes32,bytes)
  for:
  - what
- id: lib-1271
  bytecode: '0x800c32eaa2a6c93cf4cb51794450ed77fbfbb172'
  has: 631626ba7e60e01b
  says: the signature library calls isValidSignature (ERC-1271)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b99964e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/title/evidence-1: only the permit-signed swap (0x84e156f5) is lost; the second relayer
    swap (0x27a13a06) passes the user''s signature to the token''s transferWithAuthorization, and USDC checks it
    with ERC-1271 for code accounts, so the card should say only the permit-based gasless swap stops (the card was
    edited after this answer)'
- who: reader-56, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: 0x1b99964e is LBSGasless (unverified), a gasless swap relayer: its permit-based swap (0x84e156f5)
    recovers the user''s ECDSA signature and requires the user named in the call, with no ERC-1271 path; the relayer
    role only controls who submits. No stored signer to rotate, so moved to signed-shortcut-lost, PQ-19, INFORMATIONAL
    (from LOW), candidate on bytecode. Refuter objected that the second swap (0x27a13a06) hands the signature to
    the token''s transferWithAuthorization, which USDC checks with ERC-1271 for accounts with code. Reader''s correction:
    title, what-2, evidence-1 and justification now say only the permit-based swap stops.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: recover+cmp+no1271: the permit swap's check is ecrecover-only against the named user, no ERC-1271, so it stops for real-code accounts; good-sig/bad-sig confirm; direct swap remains (PQ-19)"
  claims: "3d1805f624500b5eb598479c4d6b19c2a26491f8e505f592ab331ada2928a9e6"
related: []
---

## What happens

LBSGasless lets two relayers swap a user's tokens when the user signs the swap with ECDSA. A user with real code loses the permit-based swap (an EIP-7702 delegation keeps it); the transferWithAuthorization swap stays open for tokens accepting ERC-1271 like USDC. It is not paused and holds no ETH.

## Evidence

- The [code](https://etherscan.io/address/0x1b99964e61ae48fe6a386ba8e20d9565ab445530#code) recovers a permit-based swap's signer with ECDSA and rejects it unless it is the user named; no ERC-1271 path.
- A relayer's call to the [contract](https://etherscan.io/address/0x1b99964e61ae48fe6a386ba8e20d9565ab445530#code) with a correct signature passes to the token's permit; with a wrong one it reverts with InvalidSwapSignature.

## Reviewer notes

### Mechanism

Unverified code. Function 0x84e156f5 (relayer-only: AccessControl RELAYER_ROLE, whenNotPaused, nonReentrant) checks the router against supportedRouters, marks the signed nonce used, builds an EIP-712 digest (domain LBSGasless, version 1), calls ecrecover through STATICCALL to 0x01 with all gas, and compares the result with the user address in the swap struct; on mismatch it reverts InvalidSwapSignature (0x06a0cf4a). It then calls the token's permit and transferFrom from that user to itself and swaps through the router. Simulated with eth_call at the block from relayer 0x23ef…2431: a correct signature by a fresh key named as the user passes and fails later in USDC's permit (fake permit signature); a wrong signature reverts InvalidSwapSignature. A sibling function 0x27a13a06 has the same structure without permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: The row's old root issue (a stored signer key): the recovered address is compared with the user named in each call, not a stored key; the relayer role only gates who submits.
- Ruled out: An ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: A fixed gas amount: the recovery call forwards all gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: Funds at stake: the contract holds no ETH and the tool read no priced tokens; users' tokens stay in their own accounts until a swap.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
