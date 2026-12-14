---
id: contract-78de6e44-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Permit accepts only ECDSA; a holder that moves to real code still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  code: bytecode
  code_url: https://etherscan.io/address/0x78de6e443ac2701ae943b734b1519574aa05548e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving an account to real code, plan to approve spenders with a direct approve call; permit here
  takes only ECDSA.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: approve-sel
  selector: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  fn: approve(address,uint256)
  says: the code has approve, the direct path a holder calls itself
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: good
  call: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  data: '0xd505accf00000000000000000000000000b97730a9f9f33576407ae27f2d2aa8202aec0c000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c99af5224bd2817b61a38b723a3f30f37631285df9e3c44136e582046f1ecf1cb06f2a1368bca472cf2522810a2b19b3b578e288de29fed6cb4fd5c41ab0469d0'
  is: 0x
  says: a permit signed by a fresh ECDSA key succeeds at the block, so the signed path runs
  for:
  - what
- id: n1271
  call: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  data: '0xd505accf00000000000000000000000000b97730a9f9f33576407ae27f2d2aa8202aec0c000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c99af5224bd2817b61a38b723a3f30f37631285df9e3c44136e582046f1ecf1cb0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x00b97730a9f9f33576407ae27f2d2aa8202aec0c':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: INVALID_SIGNATURE
  says: 'with code at the owner that answers the ERC-1271 magic value, a bad signature still fails: permit trusts
    only the ECDSA recovery'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ts
  call: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  fn: totalSupply()(uint256)
  is: 1000
  says: 1,000 pool tokens exist
  for:
  - evidence-2
- id: z
  call: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds all of them
  for:
  - evidence-2
- id: t0
  call: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: t1
  call: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is USDT
  for:
  - what
- id: fac
  call: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: the code names the Uniswap V2 factory
  for:
  - notes
- id: pair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: that factory's WETH/USDT pair is another address
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x78de6e443ac2701ae943b734b1519574aa05548e'
  is: 22415165
  says: it holds 22,415,165 wei of WETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x78de6e443ac2701ae943b734b1519574aa05548e'
  is: 1
  says: it holds 1 base unit of USDT
  for:
  - notes
- id: op
  storage: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  slot: 8
  is: '0x0000000000000000000000006400f5c29475bbac691ca40ef04ff5ab77740112'
  says: slot 8 holds the address the setter checks against the caller
  for:
  - notes
- id: setter
  bytecode: '0x78de6e443ac2701ae943b734b1519574aa05548e'
  has: 6344d931c2
  says: the code dispatches selector 0x44d931c2
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-78de6e44, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified WETH/USDT pool token (not Uniswap''s listed pair): permit accepts only ECDSA, no ERC-1271;
    a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live.
    Refuter agreed; it found the operator''s only setting is a per-address flag read by transfers alone.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only (n1271 reverts INVALID_SIGNATURE with ERC-1271 code), runs at the block (good), and approve returns true for a fresh caller (eth_call)"
  claims: "10139d6b4e89ef49e56edd24a73298ddaee5bc1480db907bd344764bd132b67d"
related: []
---

## What happens

This WETH/USDT pool token lets a holder approve a spender by an ECDSA signature (permit) or by calling approve; permit runs at the block. A holder whose account takes real code loses permit, which has no ERC-1271 path; approve stays. An EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x78de6e443ac2701ae943b734b1519574aa05548e#code) recovers the signer with ECDSA and rejects a mismatch even when the owner's code answers ERC-1271.
- [totalSupply](https://etherscan.io/address/0x78de6e443ac2701ae943b734b1519574aa05548e#code) is 1,000 pool tokens, all held by the zero address.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) checks the deadline, builds the EIP-712 digest with the stored domain separator and the owner's nonce, calls the ecrecover precompile with all remaining gas and requires a non-zero result equal to the owner, then sets the allowance; otherwise it reverts with UniswapV2: INVALID_SIGNATURE. A fresh key's permit succeeds at the block. approve (0x095ea7b3) sets the same allowance for the caller. The code names the Uniswap V2 factory and WETH and USDT as its tokens, but that factory's WETH/USDT pair is another address. It holds 22,415,165 wei of WETH and 1 base unit of USDT. The code also dispatches an unnamed function 0x44d931c2, and slot 8 holds 0x6400f5c29475bbac691ca40ef04ff5ab77740112; what they control is an open question.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector is absent, and permit with a bad signature still reverts when the owner's code answers the ERC-1271 magic value.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (PUSH1 1, GAS, STATICCALL).

### Questions

- The code is unverified and was read from its disassembly: can the operator in slot 8 (0x6400f5c29475bbac691ca40ef04ff5ab77740112) block permit or approve for an account through the 0x44d931c2 setter? The permit path read shows no such flag, but a verified source or decompilation should confirm it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
