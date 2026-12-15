---
id: contract-deb414b8-signed-shortcut-lost
format: 2
title: Permits stop for holders of this pool token whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  code: bytecode
  code_url: https://etherscan.io/address/0xdeb414b811c5e71a06ec65593551de4cf25acf1b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders directly with approve before moving the account to real code; do not rely on signed permits
  afterwards.
evidence_level: executed
checks:
- id: symbol
  call: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  fn: symbol()(string)
  is: UNI-V2
  says: the pool token's symbol is UNI-V2
  for:
  - what
- id: token0
  call: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is the WETH contract
  for:
  - what
- id: token1
  call: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is the USDT contract
  for:
  - what
- id: wethsym
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: token0's symbol is WETH
  for:
  - what
- id: usdtsym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: token1's symbol is USDT
  for:
  - what
- id: factory
  call: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: the factory the pool token names
  for:
  - notes
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: that factory's WETH/USDT pair is another address
  for:
  - notes
- id: okpermit
  call: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '99999999999'
  - '28'
  - '0xc0ff8273eb0c317ae12af330ccff7f40193e77771c306c4041454cb191d02871'
  - '0x09d1b9733477b8ea149d233799b264435839686dff613c2f6f3dacec26e26c87'
  is: ''
  says: a valid ECDSA permit signature of the owner goes through at the block
  for:
  - justification
  - what
- id: badplain
  call: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000bEEF'
  - '2'
  - '99999999999'
  - '28'
  - '0xc0ff8273eb0c317ae12af330ccff7f40193e77771c306c4041454cb191d02871'
  - '0x09d1b9733477b8ea149d233799b264435839686dff613c2f6f3dacec26e26c87'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature for another value reverts as invalid
  for:
  - evidence-1
  - what
- id: badstub
  call: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000bEEF'
  - '2'
  - '99999999999'
  - '28'
  - '0xc0ff8273eb0c317ae12af330ccff7f40193e77771c306c4041454cb191d02871'
  - '0x09d1b9733477b8ea149d233799b264435839686dff613c2f6f3dacec26e26c87'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: it still reverts when the owner's code answers the ERC-1271 magic value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: 'true'
  says: an owner with that code can still approve directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  fn: totalSupply()(uint256)
  is: '1000'
  says: total supply is 1000 base units at the block
  for:
  - what
- id: zerobal
  call: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds all 1000 base units
  for:
  - what
- id: mint
  call: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  fn: mint(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000c0Fe'
  from: '0x000000000000000000000000000000000000c0fe'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x202b944a0af04cb3ef2254be0e2e79c76e9deec7fd26335ac275f4044db50b00': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0xe1b48211dee1217e348f9e2d782972a6924323c6f12d23ceebbbadf354bbb37d': '0x000000000000000000000000000000000000000000000000000000003b9aca00'
  is: '999999999000'
  says: after a deposit of both tokens, any caller mints pool tokens
  for:
  - what
- id: slot8
  storage: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  slot: '0x8'
  is: '0x0000000000000000000000006400f5c29475bbac691ca40ef04ff5ab77740112'
  says: the address stored in slot 8, the only caller the 44d931c2 setter accepts
  for:
  - notes
- id: setterno
  call: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  data: '0x44d931c2000000000000000000000000000000000000000000000000000000000000c0fe'
  from: '0x000000000000000000000000000000000000c0fe'
  reverts_with: 'UniswapV2: FORBIDDEN'
  says: the 44d931c2 setter refuses another caller
  for:
  - notes
- id: setteryes
  call: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  data: '0x44d931c2000000000000000000000000000000000000000000000000000000000000c0fe'
  from: '0x6400f5c29475bbac691ca40ef04ff5ab77740112'
  is: 0x
  says: the 44d931c2 setter accepts the slot-8 address
  for:
  - notes
- id: mintflag
  call: '0xdeb414b811c5e71a06ec65593551de4cf25acf1b'
  fn: mint(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000c0Fe'
  from: '0x000000000000000000000000000000000000c0fe'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x202b944a0af04cb3ef2254be0e2e79c76e9deec7fd26335ac275f4044db50b00': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0xe1b48211dee1217e348f9e2d782972a6924323c6f12d23ceebbbadf354bbb37d': '0x000000000000000000000000000000000000000000000000000000003b9aca00'
    '0xdeb414b811c5e71a06ec65593551de4cf25acf1b':
      stateDiff:
        '0x54992090fd43e02499c8d870d3bd7e2ec790ddc37bb178330230f720891d4faa': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '999999999000'
  says: mint still works for an address that setter flagged
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-deb414b8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees and re-ran the simulations: ECDSA-only permit, dormant path anyone can reopen, direct
    approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: badstub reverts INVALID_SIGNATURE with ERC-1271 code at the owner while approve from it returns true; supply, zerobal and mint show the dormant, reopenable state"
  claims: "27184cac967eb135ef3871ab16366283811ddf4375d5f5dd93fb76829de1f9ea"
related: []
---

## What happens

This pool token (UNI-V2, for WETH and USDT) takes a permit only as the holder's ECDSA signature and never asks the holder's account code. Permit is dormant: the zero address holds the whole supply. Anyone who deposits both tokens can mint and reopen it; holders can always call approve directly.

## Evidence

- [The pool token](https://etherscan.io/address/0xdeb414b811c5e71a06ec65593551de4cf25acf1b) rejects a bad permit signature even when the holder's code answers the ERC-1271 magic value.

## Reviewer notes

### Mechanism

permit (selector d505accf) rebuilds the EIP-712 digest from the domain separator and the standard permit type hash, recovers the signer and reverts with INVALID_SIGNATURE unless it equals the owner. okpermit: a valid signature of an account without code passes at the block. badplain and badstub: a wrong signature reverts, also when the owner's code returns the ERC-1271 magic value, so no ERC-1271 branch exists. approve works from the owner with that code. Total supply is 1000 base units, all at the zero address, so no holder can sign today. mint with both tokens deposited (state override) mints pool tokens to any caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: badstub reverts with INVALID_SIGNATURE like badplain while the owner's code answers the magic value.
- Ruled out: a setter that closes the reopening: the one non-standard setter (selector 44d931c2) reverts FORBIDDEN for other callers, only the address in slot 8 can call it, and mint still works for an address it flagged.
- Ruled out: that this is the Uniswap factory's WETH/USDT pair: the factory it names returns another address for that pair.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
