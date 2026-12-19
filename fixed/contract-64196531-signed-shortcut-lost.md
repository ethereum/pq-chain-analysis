---
id: contract-64196531-signed-shortcut-lost
format: 2
title: Pair token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: 'A holder loses a way of signing, not a right: a direct approve call stays open to it.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64196531f8f446716c9e1dbdab516b0989be4d82'
  code: bytecode
  code_url: https://etherscan.io/address/0x64196531f8f446716c9e1dbdab516b0989be4d82#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not permit, once a holder account takes real code.
evidence_level: bytecode
checks:
- id: code-here-notes
  code: '0x64196531f8f446716c9e1dbdab516b0989be4d82'
  is: contract
  bytes: 14105
  says: the address holds the code the notes describe
  for:
  - notes
- id: sel-permit
  selector: '0x64196531f8f446716c9e1dbdab516b0989be4d82'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: sel-approve
  selector: '0x64196531f8f446716c9e1dbdab516b0989be4d82'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - action
  - evidence-2
  - what
- id: recover-cmp
  bytecode: '0x64196531f8f446716c9e1dbdab516b0989be4d82'
  has: 60015afa15610ec05761033492611a3473ffffffffffffffffffffffffffffffffffffffff600051168015159081611a39575b50612143565b612ca3565b905073ffffffffffffffffffffffffffffffffffffffff83161438611a2e
  says: permit sends all gas to ecrecover and requires a non-zero signer equal to owner, then writes the allowance
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x64196531f8f446716c9e1dbdab516b0989be4d82'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'a mismatch reverts with ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: approve-direct
  bytecode: '0x64196531f8f446716c9e1dbdab516b0989be4d82'
  has: 5b6024359033612ca356
  says: approve passes msg.sender as owner to the same allowance routine (0x2ca3) that permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271-bytes
  bytecode: '0x64196531f8f446716c9e1dbdab516b0989be4d82'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector bytes
  for:
  - evidence-1
  - what
- id: no1271-sel
  selector: '0x64196531f8f446716c9e1dbdab516b0989be4d82'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 selector in a PUSH4
  for:
  - evidence-1
  - what
- id: supply
  call: '0x64196531f8f446716c9e1dbdab516b0989be4d82'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pair token's total supply at the block
  for:
  - what
- id: zero-bal
  call: '0x64196531f8f446716c9e1dbdab516b0989be4d82'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the minimum liquidity locked at the zero address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64196531, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate). Dormant: the only LP supply is the 1,000-unit minimum
    at the zero address, stated with checks. Not called Uniswap''s: no getPair check. Refuter agreed; card check
    ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover-cmp and invalid-sig show permit requires ecrecover == owner, no1271 checks rule out ERC-1271, approve-direct shows approve uses the same routine with msg.sender"
  claims: "6fb427d8acf0099471e66ac4eb8a042b3f1185c981c9c9cc8e790ecba3541ade"
related: []
---

## What happens

This pair's liquidity token lets a holder approve a spender by a signed permit or by calling approve itself. A holder whose account takes real code loses only the signed way; an EIP-7702 delegation keeps working. Its only liquidity is the 1,000-unit minimum at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x64196531f8f446716c9e1dbdab516b0989be4d82#code) recovers the signer with ecrecover and requires it to equal the owner; the code has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x64196531f8f446716c9e1dbdab516b0989be4d82#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf, body at 0x1832) checks the deadline, increments nonces[owner] (mapping slot 4), hashes the EIP-2612 typehash 0x6e71edae... with DOMAIN_SEPARATOR (slot 3), calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at 0x19fc), and requires the recovered address to be non-zero and equal to owner, else 'UniswapV2: INVALID_SIGNATURE'; it then writes allowance (mapping slot 2) through the same internal routine (0x2ca3) that approve (0x095ea7b3) calls with msg.sender as owner. transfer and transferFrom move balances (mapping slot 1) with no signature. At the block totalSupply is 1,000 and balanceOf(0x0) is 1,000: the only supply is the 1,000-unit minimum, so no holder exists to use permit today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the bytes 1626ba7e and the isValidSignature selector are absent from the runtime code.
- Ruled out: a failure under EIP-8151 with nobody migrating: permit forwards all remaining gas to the precompile (GAS before STATICCALL), so the higher price does not break it; no replay is listed for this code family.
- Ruled out: the name: name() returns 'Uniswap V2', but the runtime code is not Uniswap's pair code and no getPair read ties it to Uniswap's factory; the card does not call this pair Uniswap's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
