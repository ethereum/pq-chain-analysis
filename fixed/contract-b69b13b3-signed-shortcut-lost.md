---
id: contract-b69b13b3-signed-shortcut-lost
format: 2
title: ToonSwap USDC/SUPRA LP permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  project: toonswap
  code: decompiled
  code_url: code/0x268c3162c53eb9459f8aeb84ebe665dcaff18da0443475539ca5e2ffa86af92e.sol
  copies: 11
  family: a13e7d92c1ec9d2ee84d9f1b59de27b1
  upgradeable: 'no'
value:
  usd: 345
  whose: users
  basis: held
activity:
  txs_90d: 814
impact: liveness
action: Tell LP holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: bytecode
checks:
- id: name
  call: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  fn: name()(string)
  is: Toonswap LPs
  says: the address is a ToonSwap LP token
  for:
  - project
  - what
- id: symbol
  call: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  fn: symbol()(string)
  is: Toon-LP
  says: its symbol is Toon-LP
  for:
  - notes
- id: factory
  call: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  fn: factory()(address)
  is: '0xE71205b53e2D48d8972b2e259028D83e24AE2a6B'
  says: the pair's factory is 0xe71205b5
  for:
  - notes
- id: token0
  call: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  fn: token0()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: token0 is USDC
  for:
  - what
- id: token1
  call: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  fn: token1()(address)
  is: '0xDC7404100A092c898E93708EF73F3322A7acc213'
  says: token1 is 0xdc740410
  for:
  - what
- id: token1-symbol
  call: '0xdc7404100a092c898e93708ef73f3322a7acc213'
  fn: symbol()(string)
  is: SUPRA
  says: token1's symbol is SUPRA
  for:
  - what
- id: reserves
  call: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '345083780'
  - '2680975231548683947205983'
  - '1794940187'
  says: the pair holds 345.08 USDC and 2,680,975.2 SUPRA in reserve
  for:
  - notes
- id: supply
  call: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  fn: totalSupply()(uint256)
  is: '30102916846384005'
  says: LP tokens are outstanding
  for:
  - notes
- id: sel-permit
  selector: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pair has an EIP-2612 permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  has: 546f6f6e737761703a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert ''Toonswap: INVALID_SIGNATURE'', raised when the recovered signer is zero or
    not the owner named'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-approve
  selector: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  fn: approve(address,uint256)
  says: the pair has approve, which sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - what
- id: domain
  call: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x8849b0936c4fc9a944dac2c0ff5c111bf1a94e87ad00a59d2dfa534986c6a46f'
  says: the pair's permit domain is set
  for:
  - notes
- id: permit-tx
  tx: '0xffdf8dcea3380bd063c2348a93201d05cec2256294642a22fce2294b08369965'
  to: '0x7481313e8a71437b67d9dd03ae38c5ab1531e0ae'
  ok: true
  says: holder 0x941e1f4f's removeLiquidityWithPermit of USDC/SUPRA liquidity via the router succeeded
  for:
  - evidence-2
- id: signer-nonce
  call: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  fn: nonces(address)(uint256)
  args:
  - '0x941e1f4fa541cee8066a32c3e3d636b348b30500'
  is: '1'
  says: the holder 0x941e1f4f has used one permit at this pair
  for:
  - evidence-2
- id: signer-code
  code: '0x941e1f4fa541cee8066a32c3e3d636b348b30500'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: that holder's account holds an EIP-7702 delegation, not real code
  for:
  - notes
- id: lp-supply
  call: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  fn: totalSupply()(uint256)
  is: '30102916846384005'
  says: LP outstanding
  for:
  - whose
- id: lp-farm
  call: '0xb69b13b3db8e924347f5450b67921c49849ad728'
  fn: balanceOf(address)(uint256)
  args:
  - '0x882a0f0bce7b703dfe06d142a69f4920eb954465'
  is: '30102904619431523'
  says: the ToonSwap farm holds all but 12,226,952,482 base units of the LP
  for:
  - whose
- id: farm-pool
  call: '0x882a0f0bce7b703dfe06d142a69f4920eb954465'
  fn: poolInfo(uint256)(address)
  args:
  - '2'
  is: '0xB69b13b3Db8E924347f5450b67921C49849Ad728'
  says: the farm's pool 2 is this pair
  for:
  - whose
- id: stake-a
  call: '0x882a0f0bce7b703dfe06d142a69f4920eb954465'
  fn: userInfo(uint256,address)(uint256,uint256)
  args:
  - '2'
  - '0x51fe5b36518b09af6944494c0b923abb40828a00'
  is:
  - '30023532080100586'
  - '2929048983287585068607'
  says: 0x51fe5b36 has 30,023,532,080,100,586 LP staked in pool 2
  for:
  - whose
- id: stake-b
  call: '0x882a0f0bce7b703dfe06d142a69f4920eb954465'
  fn: userInfo(uint256,address)(uint256,uint256)
  args:
  - '2'
  - '0x58eb534d5497c4111fea4bf63f337f544a98274e'
  is:
  - '79372539330937'
  - '189038659680445408'
  says: 0x58eb534d has 79,372,539,330,937 LP staked in pool 2; the two stakes sum to the farm's balance
  for:
  - whose
- id: farm-owner
  call: '0x882a0f0bce7b703dfe06d142a69f4920eb954465'
  fn: owner()(address)
  is: '0xf233EFd025165DBa04E4cb8AaAda701A7f114142'
  says: the farm's owner is 0xf233efd0, neither staker
  for:
  - whose
- id: feetosetter
  call: '0xe71205b53e2d48d8972b2e259028d83e24ae2a6b'
  fn: feeToSetter()(address)
  is: '0xf233EFd025165DBa04E4cb8AaAda701A7f114142'
  says: the factory's feeToSetter is the same team account
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b69b13b3, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: set value.whose to users and say whose money the $345 is: ''The LP is staked in the ToonSwap
    farm 0x882a0f0b (pool 2): 30,102,904,619,431,523 of 30,102,916,846,384,005 LP, by 0x51fe5b36 and 0x58eb534d;
    neither is the farm owner and factory feeToSetter 0xf233efd0.'' Back it with the checks lp-supply, lp-farm,
    farm-pool, stake-a, stake-b, farm-owner and feetosetter (for: whose). (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ToonSwap USDC/SUPRA pair (11 addresses): permit ECDSA-only (no ERC-1271) beside approve;
    345.08 USDC and ~2.68M SUPRA in reserve; nearly all LP staked in ToonSwap''s farm pool 2 by two accounts that
    are not the team (users); a holder used permit through the router. LOW -> INFORMATIONAL PQ-19, liveness, candidate.
    Refuter objected only to whose; the reader set it with the refuter''s checks and resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team toonswap rests on `name`: Toonswap LPs"
  claims: "ad044380de57772a8be04a4bf95fe6865b22b210f88153448e3a2307924b941c"
related: []
---

## What happens

This ToonSwap USDC/SUPRA pair lets a liquidity holder approve a spender for its LP tokens by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- The pair's [code](https://etherscan.io/address/0xb69b13b3db8e924347f5450b67921c49849ad728#code) has permit with a 'Toonswap: INVALID_SIGNATURE' check, approve, and no ERC-1271 selector.
- A holder [removed liquidity by permit](https://etherscan.io/tx/0xffdf8dcea3380bd063c2348a93201d05cec2256294642a22fce2294b08369965) through ToonSwap's router; its permit nonce here is 1.

## Reviewer notes

### Mechanism

The code is unverified; this reading is from the decompiled code and the bytecode. The pair is a Uniswap V2-style pair (name 'Toonswap LPs', symbol 'Toon-LP', token0 USDC, token1 SUPRA, factory 0xe71205b5). permit (selector 0xd505accf) requires an unexpired deadline, increments the owner's nonce, builds the EIP-712 digest with DOMAIN_SEPARATOR, recovers the signer with ecrecover and requires it to be non-zero and equal to the owner named in the call ('Toonswap: INVALID_SIGNATURE'), then sets the owner's allowance for the spender. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (selector 0x095ea7b3) sets the caller's allowance with no signature, so the same act stays open by a direct call; a holder with code then calls approve and the router's removeLiquidity instead of removeLiquidityWithPermit. The pair has no owner or upgrade path. The tool counts 345 USD held at the pair, its USDC reserve. The LP is staked in the ToonSwap farm 0x882a0f0b (pool 2): 30,102,904,619,431,523 of 30,102,916,846,384,005 LP, by 0x51fe5b36 and 0x58eb534d; neither is the farm owner and factory feeToSetter 0xf233efd0.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: the study's scan records no gas constant for this code, and the one recovery it traced (block 26,342,606) did not fail.
- Ruled out: the one replay the study holds for this code family (tx 0xec41ddfc9ea4f7f1a4e1333eb44819743ff900064cc130085f433e9109d26920) runs another pair, 0x8c2ab350eb6c759c083bbea2cc6e28b168254053, and succeeds under EIP-8151; it is not cited here.
- Ruled out: copy rows: this is an AMM LP pair; the other ten pairs with this code get no copy rows.
- Ruled out: whose: the reserves belong to whoever holds the LP tokens; no holder list was rebuilt, so whose is left unset.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
