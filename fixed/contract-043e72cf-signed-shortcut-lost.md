---
id: contract-043e72cf-signed-shortcut-lost
format: 2
title: SSF V2 pool token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  code: bytecode
  code_url: https://etherscan.io/address/0x043e72cf487c3e904adb61294f57a0bcab128ea6#code
  copies: 23
  family: 20249d2bf2cdb706e8e261a34f58a583
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell pool token holders that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: bytecode
checks:
- id: name
  call: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  fn: name()(string)
  is: SSF V2
  says: the pool token's name is SSF V2
  for:
  - what
- id: permit-sel
  selector: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover-match
  bytecode: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  has: 5afa1580156117d0573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906118065750886001600160a01b0316816001600160a01b0316145b611857
  says: permit calls the ecrecover precompile with all remaining gas and goes on only if the result is non-zero
    and equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the failure branch reverts with ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: permit-approves
  bytecode: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  has: 5b611862898989611df8
  says: after the match, permit calls the allowance routine at 0x1df8 with owner, spender and value
  for:
  - evidence-2
  - what
- id: approve-direct
  bytecode: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  has: 6000610b1c338484611df8
  says: approve calls the same allowance routine with the caller as the owner, and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance-write
  bytecode: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  has: 5b6001600160a01b03808416600081815260026020908152604080832094871680845294825291829020859055815185815291517f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925
  says: the routine at 0x1df8 writes allowance[owner][spender] and emits Approval
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: reserves
  call: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 832492350997964319763
  - 38567
  - 1725600731
  says: 'the reserves were last updated at timestamp 1725600731 (2024-09-06): no swap, mint, burn or sync since
    then'
  for:
  - what
- id: supply
  call: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  fn: totalSupply()(uint256)
  is: 5637251674185
  says: the pool token's supply at the block
  for:
  - what
  - whose
- id: factory
  call: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  fn: factory()(address)
  is: '0x1029e4b41973db7dd1681d5e6300b8d45e33371c'
  says: the pool's factory
  for:
  - what
  - whose
- id: fee-to
  call: '0x1029e4b41973db7dd1681d5e6300b8d45e33371c'
  fn: feeTo()(address)
  is: '0x46c53b06b738c6c1cb89690b8571b4c064defb90'
  says: the factory's protocol fee recipient
  for:
  - what
  - whose
- id: fee-code
  code: '0x46c53b06b738c6c1cb89690b8571b4c064defb90'
  is: contract
  says: the fee recipient is a contract
  for:
  - what
- id: fee-lp
  call: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x46c53b06b738c6c1cb89690b8571b4c064defb90'
  is: 5637251673185
  says: the fee recipient holds the whole supply except 1,000
  for:
  - what
  - whose
- id: zero-lp
  call: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the other 1,000
  for:
  - what
  - whose
- id: tx-permit
  tx: '0x46d9d853c46f8b0e024540a1dc1baaf7dee03ecdf5f2008bcf8b7319819a6f94'
  to: '0x0fe3c8997706193a41fb40a951fce5745f9a1a91'
  ok: true
  says: a removeLiquidityWithPermit call to the router succeeded in December 2021
  for:
  - evidence-3
- id: permit-log
  logs: '0x043e72cf487c3e904adb61294f57a0bcab128ea6'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x000000000000000000000000e8da3a35c93cb64789bc153da65d82a33d90c47a'
  from: 13737161
  to: 13737161
  has: 0fe3c8997706193a41fb40a951fce5745f9a1a91
  says: in that block the pool logged the holder's Approval of the router, which permit set
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-043e72cf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SSF V2 pair: permit is ECDSA-only with a direct approve beside it. No signing holder holds tokens
    today (the fee recipient is a contract), but anyone can mint by adding liquidity and an EOA used permit in 2021,
    so the path is open. Dormant since 2024-09. INFORMATIONAL PQ-19 notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief.md re-ran checks: permit needs ecrecover == owner with no 1271 selector (recover-match, no-1271); approve sets the caller's allowance via the same routine (approve-direct)"
  claims: "410fae03bfc8d54bd064fdf11943fd45aa653579004fe499f99d7131198a2f7c"
related: []
---

## What happens

SSF V2 pool tokens can be approved by ECDSA-signed permit or by direct approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Dormant: reserves unchanged since September 2024; a contract, the fee recipient, holds all tokens but 1,000 at address zero.

## Evidence

- [permit](https://etherscan.io/address/0x043e72cf487c3e904adb61294f57a0bcab128ea6#code) reverts with INVALID_SIGNATURE unless ecrecover returns the holder; the code has no ERC-1271 selector.
- [approve](https://etherscan.io/address/0x043e72cf487c3e904adb61294f57a0bcab128ea6#code) sets the caller's own allowance through the same routine permit uses, with no signature.
- A [December 2021 withdrawal](https://etherscan.io/tx/0x46d9d853c46f8b0e024540a1dc1baaf7dee03ecdf5f2008bcf8b7319819a6f94) used permit: the pool logged the holder's approval of the router.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (selectors of permit, approve, mint, burn, swap, skim, sync; revert strings 'UniswapV2: ...'). permit checks the deadline, increments nonces[owner], builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x17be), and requires the result to be non-zero and equal to the owner argument (0x17de-0x1806), else reverts 'UniswapV2: INVALID_SIGNATURE'. It then jumps to the allowance routine at 0x1df8 with (owner, spender, value); that routine writes allowance[owner][spender] (mapping in slot 2) and emits Approval. approve (0x0b1c) calls the same routine with CALLER as the owner. No ERC-1271 selector is in the code, so a holder whose account has real code gets no address back from the recovery under EIP-8151 and permit reverts; approve keeps working. State at the block: getReserves timestamp 1725600731 (2024-09-06), so no swap, mint, burn or sync since then. totalSupply 5,637,251,674,185: 1,000 at the zero address and the rest at the factory's feeTo 0x46c53b06b738c6c1cb89690b8571b4c064defb90, a contract. The factory's feeToSetter is 0xa28c462f081e5c4facb63871554bce2405144555, an account without code, which itself recovered once through permit in block 13,757,903 (dossier lead, not cited). mint has no caller check once supply is non-zero, so anyone who adds liquidity can hold tokens again and use permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 23 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (GAS then STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an ERC-1271 path for holders with real code: neither the final nor the legacy isValidSignature selector is in the code.
- Ruled out: another signed function: the scanner counts one recovery in the code, and it is in permit.
- Ruled out: a path closed for good: the pool is dormant and no account that can sign holds its tokens today, but mint is open, so anyone who adds liquidity can hold tokens and use permit again.
- Ruled out: other copies: 22 more addresses run this code; this card covers this address's state only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
