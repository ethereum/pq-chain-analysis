---
id: contract-bf2c0599-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose permit here
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf2c05997fb1a3f82950326adf0e2b16419a4358'
  code: bytecode
  code_url: https://etherscan.io/address/0xbf2c05997fb1a3f82950326adf0e2b16419a4358#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit for these pool shares before moving a holder account to real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0xbf2c05997fb1a3f82950326adf0e2b16419a4358'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit selector
  for:
  - action
  - justification
  - what
- id: approve
  call: '0xbf2c05997fb1a3f82950326adf0e2b16419a4358'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: approve called directly by an arbitrary account succeeds and returns true, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa
  bytecode: '0xbf2c05997fb1a3f82950326adf0e2b16419a4358'
  has: 6101e280820193601f1981019281900390910190855afa
  says: the runtime code has a staticcall that forwards all gas, laid out as a call to the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0xbf2c05997fb1a3f82950326adf0e2b16419a4358'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the runtime code holds the revert text ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: badsig
  call: '0xbf2c05997fb1a3f82950326adf0e2b16419a4358'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'permit with a signature that does not recover the named holder reverts with ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xbf2c05997fb1a3f82950326adf0e2b16419a4358'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector 0x1626ba7e
  for:
  - evidence-1
  - justification
  - what
- id: no1271old
  bytecode: '0xbf2c05997fb1a3f82950326adf0e2b16419a4358'
  has: 20c13b0b
  absent: true
  says: the runtime code does not hold the legacy ERC-1271 selector 0x20c13b0b
  for:
  - evidence-1
  - what
- id: supply
  call: '0xbf2c05997fb1a3f82950326adf0e2b16419a4358'
  fn: totalSupply()(uint256)
  is: 100000089998616
  says: the total supply of pool shares is 100,000,089,998,616
  for:
  - evidence-2
  - what
- id: zero
  call: '0xbf2c05997fb1a3f82950326adf0e2b16419a4358'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds 1,000 pool shares, so the rest is held by other accounts
  for:
  - evidence-2
  - what
- id: lock
  storage: '0xbf2c05997fb1a3f82950326adf0e2b16419a4358'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the reentrancy lock in slot 12 is 1, unlocked
  for:
  - what
- id: mint
  call: '0xbf2c05997fb1a3f82950326adf0e2b16419a4358'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'UniswapV2: INSUFFICIENT_LIQUIDITY_MINTED'
  says: mint called by an arbitrary account with no deposit reaches the liquidity check, not a caller check
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bf2c0599, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover with no 1271 selector, badsig revert, direct approve succeeding, open lock and mint, and supply beyond the zero address's 1,000 settle every claim; path stated live"
  claims: "e8e3621fbe8f4d801f9e6a5f0e4ee66aacf42e989ff6deb917c003ea2ed45bbc"
related: []
---

## What happens

This pool share token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps it. The path is live: accounts besides the zero address hold shares, and deposits are open.

## Evidence

- [permit](https://etherscan.io/address/0xbf2c05997fb1a3f82950326adf0e2b16419a4358#code) recovers the signer with ecrecover, rejects a signature that is not the holder's, and makes no ERC-1271 call.
- [approve](https://etherscan.io/address/0xbf2c05997fb1a3f82950326adf0e2b16419a4358#code) sets the caller's own allowance without a signature; 100,000,089,998,616 shares exist, 1,000 at the zero address.

## Reviewer notes

### Mechanism

Unverified pair code (token0 0x7791b70aeea9a87ca04a99a3a9cd7e1aff72f7d2, token1 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2). permit (0xd505accf) builds its digest, calls the ecrecover precompile with all gas (one staticcall laid out for it, at offset 0x19a3), and requires the recovered address to be non-zero and equal to the owner argument, else it reverts with 'UniswapV2: INVALID_SIGNATURE'; a call with a made-up signature reverts so. approve (0x095ea7b3) sets the allowance of msg.sender directly. Neither ERC-1271 selector is in the code. Under EIP-8151 a holder whose account has real code gets no address back, so its permit reverts; approve still works for it. Judged from a decompiler reading and the disassembly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: the ecrecover staticcall passes GAS, all gas.
- Ruled out: a closed path: the reentrancy lock (slot 12) is 1, and mint called from an arbitrary account (0x1111111111111111111111111111111111111111) reaches the liquidity check and reverts with 'UniswapV2: INSUFFICIENT_LIQUIDITY_MINTED', not a caller check.
- Ruled out: a signature checked later: permit uses the signature in the same call; it is not a voucher another party holds.
- Ruled out: unused code: totalSupply() is 100,000,089,998,616 and the zero address holds 1,000 of it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
