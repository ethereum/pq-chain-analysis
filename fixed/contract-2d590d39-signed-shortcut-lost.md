---
id: contract-2d590d39-signed-shortcut-lost
format: 2
title: Holders of this pair's LP token lose permit if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks by itself: a holder that moves to real code loses only permit, and approve still
  works.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  code: bytecode
  code_url: https://etherscan.io/address/0x2d590d39671324b05960f293fc8643ba004a3e0a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve, not permit, for LP holders whose accounts move to real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: approve-sel
  selector: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  fn: approve(address,uint256)(bool)
  says: the code dispatches approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - what
- id: recover
  bytecode: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  has: 60015afa15610e5f57610314926119a573ffffffffffffffffffffffffffffffffffffffff6000511680151590816119aa575b50612625565b612fb056
  says: permit calls ecrecover with all gas, requires a non-zero result matching the owner, then sets the allowance
    at 0x2fb0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  has: 5b905073ffffffffffffffffffffffffffffffffffffffff8316143861
  says: the recovered address is compared with EQ to the owner argument before the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'a mismatch reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: same-approve
  bytecode: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  has: 5b6024359033612fb056
  says: approve passes CALLER as owner to the same internal step at 0x2fb0 that permit ends in
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-3000
  bytecode: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  has: 610bb8
  absent: true
  says: the code pushes no constant 3,000
  for:
  - notes
- id: code
  code: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  is: contract
  bytes: 14862
  says: 'the address holds real code of the expected size (served bytecode: 14,862 bytes)'
  for:
  - notes
- id: token0
  call: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pair was initialized with WETH as token0
  for:
  - what
- id: token1
  call: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pair was initialized with USDT as token1
  for:
  - what
- id: supply
  call: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  fn: totalSupply()(uint256)
  is: 1000
  says: 1,000 LP units exist at the block
  for:
  - what
- id: lp-burned
  call: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all 1,000 LP units are the minimum liquidity locked at the zero address
  for:
  - what
- id: gate-slot5
  storage: '0x2d590d39671324b05960f293fc8643ba004a3e0a'
  slot: '0x5'
  is: '0x0000000000000000000000009bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  says: the fixed address 0x9bac1cd6...5618 that initialize, 0x407e22f9 and 0x9bc5d0ef require as caller and skim
    pays
  for:
  - notes
- id: uni-pair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: Uniswap V2's factory lists another address as the WETH/USDT pair, not this one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2d590d39, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); deployer-only paths are in the reviewer notes, not
    on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with checks.
    Not Uniswap''s pair (getPair). Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; only the minimum supply; getPair shows it is not Uniswap's"
  claims: "ebd520fccb6cf144ebe232cfe36a8904d24ccecbe21149fa592fa5fb772a94c7"
related: []
---

## What happens

This unverified WETH/USDT pair offers an ECDSA permit for its LP token beside approve. permit needs a signature that recovers the holder, so a holder whose account takes real code loses it; approve still works. No one holds LP tokens: its only supply is the 1,000-unit minimum at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x2d590d39671324b05960f293fc8643ba004a3e0a#code) recovers the signer and reverts with INVALID_SIGNATURE unless it is the holder; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x2d590d39671324b05960f293fc8643ba004a3e0a#code) sets the caller's allowance through the same internal step that permit ends in.

## Reviewer notes

### Mechanism

Bytecode only (no decompiled reading). The code is a Uniswap-V2-style pair (name constant 'Uniswap V2', symbol 'UNI-V2'), with five extra selectors. permit (0xd505accf, entry 0x17a3) checks the deadline (EXPIRED), increments nonces (mapping slot 4), hashes the EIP-2612 Permit struct (typehash 0x6e71edae...26c9) under the DOMAIN_SEPARATOR in slot 3, and calls the ecrecover precompile with all remaining gas (0x196d: PUSH1 1, GAS, STATICCALL). It requires the recovered address to be non-zero and equal to the owner argument (0x19aa), else reverts 'UniswapV2: INVALID_SIGNATURE' (0x2625), then jumps to the internal approve at 0x2fb0, which writes allowance (mapping slot 2) and logs Approval. approve (0x095ea7b3, entry 0x0586) calls the same 0x2fb0 with CALLER as owner. totalSupply is slot 0, balanceOf mapping slot 1; No ERC-1271 selector and no other recovery is in the code; the scanner counts one recovery.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code; permit compares the recovered address with the owner argument only.
- Ruled out: direct-path: approve(address,uint256) sets the same allowance for the caller with no signature (both paths end in the internal step at 0x2fb0).
- Ruled out: breaks-by-itself / fixed gas: the one precompile call forwards GAS, not a constant (no PUSH2 0x0bb8 in the code); the dossier lists no replays for this code family and no call in the 90 days to the block.
- Ruled out: path-closed: totalSupply is 1,000, all at the zero address, so no LP holder exists at the block; mint (0x6a627842, entry 0x0b25) has no caller check (CALLER appears only in the Mint event), so anyone who adds liquidity becomes a holder and the permit path reopens.
- Ruled out: fixed-address paths: initialize (0x485cc955), 0x407e22f9 (writes slots 11 and 12) and 0x9bc5d0ef (writes slot 6) require CALLER to equal the address in slot 5 (0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618 at the block) (else 'FBD' or 'UniswapV2: FORBIDDEN'); skim sends the excess to the slot-5 address rather than to its argument. swap takes a separate branch keyed on the block environment and on a tx.origin mapping at slot 17 that no runtime function writes. None of these touches a signature or the permit path.
- Ruled out: project: the code carries Uniswap's name strings, but Uniswap V2's factory lists 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852 as its WETH/USDT pair, not this address; no project is attributed.
- Ruled out: unused-implementation / copies: the dossier lists no copies, no proxy pointing here and no dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
