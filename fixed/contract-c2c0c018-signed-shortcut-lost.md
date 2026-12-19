---
id: contract-c2c0c018-signed-shortcut-lost
format: 2
title: 'UNI-V2 lookalike pair: permit stops for holders with real account code'
status: candidate
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose only the signed approval; approve by direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  code: bytecode
  code_url: https://etherscan.io/address/0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have holders whose accounts take real code call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: name
  call: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  fn: name()(string)
  is: Uniswap V2
  says: the token's name on chain is Uniswap V2
  for:
  - what
- id: symbol
  call: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  fn: symbol()(string)
  is: UNI-V2
  says: the token's symbol on chain is UNI-V2
  for:
  - what
- id: token0
  call: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is the WETH contract
  for:
  - what
- id: token1
  call: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is the USDT contract
  for:
  - what
- id: weth-sym
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: token0's symbol is WETH
  for:
  - evidence-2
  - what
- id: usdt-sym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: token1's symbol is USDT
  for:
  - evidence-2
  - what
- id: factory
  call: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: the factory this contract names
  for:
  - evidence-2
  - what
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: that factory lists another address as its WETH/USDT pair
  for:
  - evidence-2
  - what
- id: permit-sel
  selector: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: ecrecover
  bytecode: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cdddf3cc6267ed465c8c0690c9a927383d09ea39332649808a5e3cc1a80de3b980444ae930df3182c18ea65e8d141ad2604cf24f6fa05492a526d0b2414912a3a'
  is: 0x
  says: a permit signed with ECDSA by the key of 0x7e5f4552091a69125d5dfcb7b8c2659029395bdf for that owner goes
    through at the block
  for:
  - what
- id: permit-wrong-owner
  call: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cdddf3cc6267ed465c8c0690c9a927383d09ea39332649808a5e3cc1a80de3b980444ae930df3182c18ea65e8d141ad2604cf24f6fa05492a526d0b2414912a3a'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'the same signature naming another owner is refused: the recovered address must be the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-expired
  call: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001cdddf3cc6267ed465c8c0690c9a927383d09ea39332649808a5e3cc1a80de3b980444ae930df3182c18ea65e8d141ad2604cf24f6fa05492a526d0b2414912a3a'
  reverts_with: 'UniswapV2: EXPIRED'
  says: a permit past its deadline is refused
  for:
  - what
- id: approve
  call: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: a holder can approve by a direct call without a signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  fn: totalSupply()(uint256)
  is: 1000
  says: the total supply is 1,000 units
  for:
  - what
- id: zero-holds
  call: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds all 1,000 units
  for:
  - what
- id: mint-anyone
  call: '0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af'
  fn: mint(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000002'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x75a6b841dc1d0ddec203ac7788386ff9d0a3ccd4fb5c9b9b452100d833f89adb': '0x0000000000000000000000000000000000000000000000000000000001d5daec'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0xb2cddcf15f912aa2198853dcd767a821da2a8db5bb19200ffbc7480617840a9b': '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: 1000
  says: 'with WETH and USDT sent to the pair (balances doubled by override), any caller''s mint gives it 1,000 units:
    anyone can become a holder'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c2c0c018, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''Permit is live'' is wrong for what it gates: the only units are the 1,000 burned at
    the zero address, so nobody can use permit to approve anything today; the card should say the path is dormant
    and that anyone can reopen it by sending WETH and USDT to the pair and calling mint, which then gives them units
    they can permit. (the card was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter''s objection applied: permit is dormant, not live, since all units sit at the zero address;
    anyone who adds liquidity reopens it. PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-wrong-owner, no-1271 and approve checks pass at the block; dormant state backed by supply, zero-holds and mint-anyone; getpair shows the lookalike; no other card"
  claims: "103198a50c3a01a349d320a57b21ce764d59a2bf730cd4a99a87b3a494a09bec"
related: []
---

## What happens

This unverified token is named Uniswap V2 but is not the WETH/USDT pair its factory lists. Permit takes only the holder's ECDSA signature: a holder whose account takes real code loses it, keeping approve. Permit is dormant: the zero address holds all 1,000 units, yet adding liquidity mints more.

## Evidence

- The [bytecode](https://etherscan.io/address/0xc2c0c018b15d89f4d280d57aafd71a1826b1c4af#code) of permit recovers the signer with ECDSA, reverts with INVALID_SIGNATURE unless it is the owner, and has no ERC-1271 call.
- The [factory](https://etherscan.io/address/0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f#readContract) this token names returns another address from getPair for WETH and USDT.

## Reviewer notes

### Mechanism

permit (selector d505accf) checks the deadline against the block time (EXPIRED), increments the owner's nonce, builds the EIP-712 digest from the stored domain separator and the permit typehash, calls the ecrecover precompile with all gas, and requires a nonzero recovered address equal to the owner (INVALID_SIGNATURE) before it sets the allowance. A valid ECDSA permit goes through at the block; one naming another owner or past its deadline is refused. approve sets the caller's allowance with no signature. No ERC-1271 selector appears in the code. The supply of 1,000 units sits at the zero address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector appears in the code.
- Ruled out: a fixed gas amount: the recovery forwards all gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: a closed path: a correctly signed permit goes through at the block, and an expired one is refused only for its own deadline.

### Questions

- Which team runs this pair? Its code is unverified and the factory it names lists another WETH/USDT pair, so no team is named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
