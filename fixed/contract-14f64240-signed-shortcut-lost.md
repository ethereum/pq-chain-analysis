---
id: contract-14f64240-signed-shortcut-lost
format: 2
title: ERNE pool's LP permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder with real code loses the signed permit; approve still grants the same allowance, so nothing
  locks.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14f6424006d17e3e29136374d6abb10668fc942a'
  project: erne-finance
  code: bytecode
  code_url: https://etherscan.io/address/0x14f6424006d17e3e29136374d6abb10668fc942a#code
  copies: 5
  family: c2821eb5fcf82ced6751cb8509d45047
  upgradeable: 'no'
value:
  usd: 15
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x14f6424006d17e3e29136374d6abb10668fc942a'
  has: 855afa158015611666573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b0381161580159061169c5750886001600160a01b0316816001600160a01b0316145b6116ed57
  says: permit calls the ecrecover precompile with all remaining gas and requires a non-zero result equal to the
    owner argument
  for:
  - evidence-1
  - what
- id: sel-permit
  selector: '0x14f6424006d17e3e29136374d6abb10668fc942a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the permit function is in the code
  for:
  - evidence-1
- id: sel-approve
  selector: '0x14f6424006d17e3e29136374d6abb10668fc942a'
  fn: approve(address,uint256)
  says: the approve function is in the code
  for:
  - action
- id: permit-bad
  call: '0x14f6424006d17e3e29136374d6abb10668fc942a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x8f6f52b77abfa077065652e5129a328acf32d653'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'ERNEswapV2: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the owner named reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x14f6424006d17e3e29136374d6abb10668fc942a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x8f6f52b77abfa077065652e5129a328acf32d653'
  is: 'true'
  says: the LP holder can approve a spender directly, no signature
  for:
  - action
  - justification
  - what
- id: lpname
  call: '0x14f6424006d17e3e29136374d6abb10668fc942a'
  fn: name()(string)
  is: ERNE Lp token
  says: the pool's LP token is named ERNE Lp token
  for:
  - project
  - what
- id: t0
  call: '0x14f6424006d17e3e29136374d6abb10668fc942a'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: one side of the pool is WETH
  for:
  - what
- id: t1
  call: '0x14f6424006d17e3e29136374d6abb10668fc942a'
  fn: token1()(address)
  is: '0xcf978be45f74ab6f4da0e68b24624657f40a3d9b'
  says: the other side is the ERNE token
  for:
  - what
- id: t1name
  call: '0xcf978be45f74ab6f4da0e68b24624657f40a3d9b'
  fn: name()(string)
  is: ERNE finance
  says: the pool's other token is ERNE finance's
  for:
  - project
- id: reserves
  call: '0x14f6424006d17e3e29136374d6abb10668fc942a'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '8452245330216219'
  - '360750016362115488868069'
  - '1771575887'
  says: the reserves last changed at timestamp 1771575887, 2026-02-20
  for:
  - what
- id: last-tx
  tx: '0x39511615fbc53330ffe8b8a01fed54e0354cb0d065d36fc082be5237c249adfb'
  to: '0x00000f91109c4d0007e90000d9facad5298a0cac'
  ok: true
  says: the latest trade through the pool, a swap on 2026-02-20 (block 24,496,851)
  for:
  - what
- id: lp-holder
  call: '0x14f6424006d17e3e29136374d6abb10668fc942a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f6f52b77abfa077065652e5129a328acf32d653'
  is: '54999999999999999000'
  says: one address holds all LP tokens but the 1,000 locked wei
  for:
  - notes
- id: supply
  call: '0x14f6424006d17e3e29136374d6abb10668fc942a'
  fn: totalSupply()(uint256)
  is: '55000000000000000000'
  says: the LP supply
  for:
  - notes
- id: holder-eoa
  code: '0x8f6f52b77abfa077065652e5129a328acf32d653'
  is: empty
  says: 'the LP holder has no code: an ECDSA key'
  for:
  - notes
- id: holder-nonce
  call: '0x14f6424006d17e3e29136374d6abb10668fc942a'
  fn: nonces(address)(uint256)
  args:
  - '0x8f6f52b77abfa077065652e5129a328acf32d653'
  is: '0'
  says: the LP holder has never used permit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14f64240, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERNE''s WETH/ERNE pool (unverified code, a Uniswap V2 copy, read from the bytecode; the project
    slug rests on the tokens'' on-chain names): its LP token''s permit needs the holder''s ECDSA signature (no ERC-1271),
    and approve grants the same allowance directly. A holder whose account takes real code loses only permit: a
    migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. Last traded on 2026-02-20. One account
    with no code holds all LP tokens; whose stays empty. Three other pairs of the same factory traded in November
    2026 get rows added from this one. A candidate: unverified code. The refuter agreed. Read by the reader; no
    correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover to equal owner (bytecode, revert INVALID_SIGNATURE) and the holder's approve returns true; last swap at block 24,496,851 matches getReserves' timestamp"
  claims: "b5b8672cfd1df333f139c2f1d6867dff25534396b950e802e8aab9768d569ade"
related: []
---

## What happens

This ERNE WETH/ERNE pool lets an LP token holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses the permit; approve keeps working, and an EIP-7702 delegation keeps both. The pool last traded on 20 February 2026.

## Evidence

- [Bytecode](https://etherscan.io/address/0x14f6424006d17e3e29136374d6abb10668fc942a#code): permit recovers the signer with ecrecover and reverts INVALID_SIGNATURE unless it is the owner named.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 pair fork (revert strings 'ERNEswapV2: ...'; name() 'ERNE Lp token', token0 WETH, token1 the ERNE token, factory 0x32fe338d...). permit(owner,spender,value,deadline,v,r,s) builds the EIP-712 digest, STATICCALLs the ecrecover precompile with all remaining gas (GAS opcode, no constant), and requires the result to be non-zero and equal to owner, else reverts 'ERNEswapV2: INVALID_SIGNATURE'; on success it sets the allowance. approve(spender,value) sets the same allowance for msg.sender. Under EIP-8151 a holder whose account has real code recovers nothing, so its permits revert; it can still call approve (a simulated approve from the LP holder returns true). At the block one EOA (0x8f6f52b7..., nonce 33, no code) holds all LP tokens but the 1,000 locked wei, and its permit nonce is 0: it never used permit. The pool holds about 0.0085 WETH and ERNE; its reserves last changed at timestamp 1771575887 (2026-02-20), by a swap in tx 0x39511615...

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a fixed gas amount: the precompile call takes its gas from the GAS opcode (bytes 855afa), no constant; the scanner found no constant gas either.
- Ruled out: an ERC-1271 path for holders with code: the code has no isValidSignature selector and permit compares the recovered address only.
- Ruled out: a lost act: approve does the same as permit by a direct call (simulated from the LP holder, returns true).
- Ruled out: unused code: the pool trades on its own (last swap 2026-02-20) and one LP holder holds its liquidity.
- Ruled out: copies: the factory's four other pairs run the same code with their own state: 0x479f9bba8e0264325155a60526eb1e92ba74c387, 0x67d78935b4383c35799e76d3ac72bfbfc215421b, 0xafc2c4788fec26727f74d82143b709df21d15485 (traded in 2026-11), 0xc50cdb9cdc91f3d6ad134a75b777a10b603a236c (last traded 2020).

### Questions

- Whose money is in the pool: is the only LP holder 0x8f6f52b77abfa077065652e5129a328acf32d653 a liquidity provider or the ERNE team's own key?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
