---
id: contract-ce80f411-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's signed permit
status: candidate
severity: INFORMATIONAL
justification: 'Only a way of signing is lost: holders can still call approve, and no account can sign for the tokens
  today.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce80f41109e4faa246b112005a038f4acb0c164a'
  code: bytecode
  code_url: https://etherscan.io/address/0xce80f41109e4faa246b112005a038f4acb0c164a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit from any holder account that will take real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xce80f41109e4faa246b112005a038f4acb0c164a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - action
  - evidence-1
  - what
- id: typehash
  bytecode: '0xce80f41109e4faa246b112005a038f4acb0c164a'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 permit type hash that permit signs
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xce80f41109e4faa246b112005a038f4acb0c164a'
  has: 9060015afa
  says: permit calls the ecrecover precompile at address 1 with all remaining gas
  for:
  - action
  - evidence-1
  - what
- id: bad-sig
  bytecode: '0xce80f41109e4faa246b112005a038f4acb0c164a'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: permit reverts with INVALID_SIGNATURE when the recovered address is not the holder
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0xce80f41109e4faa246b112005a038f4acb0c164a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0xce80f41109e4faa246b112005a038f4acb0c164a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any account can set an allowance by calling approve itself, with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xce80f41109e4faa246b112005a038f4acb0c164a'
  fn: totalSupply()(uint256)
  is: 1000
  says: the token's total supply is 1,000 units
  for:
  - evidence-2
  - justification
  - what
- id: zero-holds
  call: '0xce80f41109e4faa246b112005a038f4acb0c164a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds 1,000 units, the whole supply
  for:
  - evidence-2
  - justification
  - what
- id: mint-open
  call: '0xce80f41109e4faa246b112005a038f4acb0c164a'
  data: '0x6a6278420000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x087e2c93bfc32cca754d5d7b1154ac55e886772bbe3d30ca5c8545a25cf85dc5': '0x0000000000000000000000000000000000000000000000000000000000000002'
    '0x51d7cb4104991fb7b50dc450fd0dd5096f8fc11f':
      stateDiff:
        '0x3da33aab2db26450b2f03d425bfecf941b106e1345a0583084ebbaba298a3664': '0x000000000000000000000000000000000000000000000000000000000028b950'
  is: '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: after both reserve balances double, mint issues 1,000 new tokens to an ordinary caller
  for:
  - what
- id: decimals-18
  call: '0xce80f41109e4faa246b112005a038f4acb0c164a'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ce80f411, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the zero address holds 1,000 base units (0.000000000000001 tokens, 18 decimals),
    not 1,000 tokens; the card should say 1,000 base units or 0.000000000000001 tokens (the card was edited after
    this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter''s objection applied: the zero address holds 1,000 base units (18 decimals), not 1,000 tokens;
    the rest holds, PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover/INVALID_SIGNATURE bytes, no 0x1626ba7e, approve call true, and supply 1000 all at address 0 with mint-open simulation back a dormant PQ-19 permit beside approve"
  claims: "f7ea68a4234cdb17f5af0eef95ec7dc7b9908bf84e08d97639a19aec1f3c553e"
related: []
---

## What happens

This token lets a holder approve a spender by ECDSA-signed permit or by calling approve. Permit needs a signature that recovers to the holder, so a holder whose account takes real code loses it. It is dormant: the zero address holds all its tokens, and anyone who adds liquidity gets new ones.

## Evidence

- Its [code](https://etherscan.io/address/0xce80f41109e4faa246b112005a038f4acb0c164a#code) recovers the permit signer with ecrecover and reverts with INVALID_SIGNATURE unless it is the holder.
- Its [balanceOf](https://etherscan.io/address/0xce80f41109e4faa246b112005a038f4acb0c164a#readContract) gives the zero address 1,000 base units (18 decimals), the whole supply.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) hashes the EIP-2612 permit type, calls the ecrecover precompile with all remaining gas, and reverts with INVALID_SIGNATURE unless the recovered address is the holder; it then sets the allowance. There is no ERC-1271 call. approve sets an allowance for the caller with no signature. totalSupply is 1,000 and the zero address holds all of it, so no account can sign a permit today. A simulated mint after doubling both reserve token balances returns 1,000 new tokens to an ordinary address, so adding liquidity reopens permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile passes GAS, so the higher price under EIP-8151 does not break it.
- Ruled out: a closed path: mint has no caller restriction in the simulation, so anyone can reopen permit by adding liquidity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
