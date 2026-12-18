---
id: contract-b4ee266d-signed-shortcut-lost
format: 2
title: FlamingSwap FFARM/WETH pool's LP permit stops for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an LP holder moves its account to real code, and that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  project: flamingswap
  code: bytecode
  code_url: https://etherscan.io/address/0xb4ee266d39de1f72849eef84b57214a06bdc4151#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set LP allowances with approve, not permit, before moving a holder's account to real code.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c660e90a447ae7b3dcb599d053e577290515258ce6ac76daf5a3192f486e594176709e0642e719d1c89263ae9d97dfe021bf2189aa79797d08b2b5d96eab35fd3'
  is: 0x
  says: a permit for owner 0x7e5f...5bdf signed with ECDSA by its key succeeds at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c660e90a447ae7b3dcb599d053e577290515258ce6ac76daf5a3192f486e594176709e0642e719d1c89263ae9d97dfe021bf2189aa79797d08b2b5d96eab35fd3'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature over a changed amount recovers another address and the permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigstr
  bytecode: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code carries the ''UniswapV2: INVALID_SIGNATURE'' revert reason of the owner comparison'
  for:
  - evidence-1
- id: gas
  bytecode: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  has: 855afa1580156119b457
  says: the recovery's STATICCALL takes all remaining gas (GAS STATICCALL), no fixed amount
  for:
  - what
- id: no1271
  selector: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: no1271-legacy
  bytecode: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-2
  - what
- id: approve-call
  call: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x8435ac7cdcb036f51cb192a40b4dd54bb383921f'
  is: true
  says: the LP holder sets an allowance by calling approve directly
  for:
  - action
  - evidence-3
  - justification
  - what
- id: lpname
  call: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  fn: name()(string)
  args: []
  is: FlamingSwap LP Token V1
  says: the pool's LP token names FlamingSwap on chain
  for:
  - project
  - what
- id: token0
  call: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  fn: token0()(address)
  args: []
  is: '0xb00381dcaf378664b32596a612c2c83de4a81dc0'
  says: token0 is FFARM
  for:
  - what
- id: token1
  call: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH
  for:
  - what
- id: sym0
  call: '0xb00381dcaf378664b32596a612c2c83de4a81dc0'
  fn: symbol()(string)
  args: []
  is: FFARM
  says: token0's symbol is FFARM
  for:
  - what
- id: sym1
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  args: []
  is: WETH
  says: token1's symbol is WETH
  for:
  - what
- id: supply
  call: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  fn: totalSupply()(uint256)
  args: []
  is: '33119103248729425705'
  says: the LP supply is 33,119,103,248,729,425,705 units
  for:
  - evidence-3
- id: lp-holder
  call: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8435ac7cdcb036f51cb192a40b4dd54bb383921f'
  is: '33119103248729424705'
  says: 0x8435...921f holds all LP units but 1,000
  for:
  - evidence-3
- id: lp-zero
  call: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds 1,000 LP units
  for:
  - evidence-3
- id: holder-code
  code: '0x8435ac7cdcb036f51cb192a40b4dd54bb383921f'
  is: empty
  says: the LP holder's account has no code
  for:
  - evidence-3
- id: factory
  call: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  fn: factory()(address)
  args: []
  is: '0x190de8310d51750c6f92fb8d4227eaa5c2613f8f'
  says: the pool's factory is 0x190de831
  for:
  - notes
- id: bal-ffarm
  call: '0xb00381dcaf378664b32596a612c2c83de4a81dc0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  is: '102615170194498546705011428'
  says: the pool's FFARM balance, equal to its reserve
  for:
  - notes
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  is: '10882956789316'
  says: the pool's WETH balance, equal to its reserve
  for:
  - notes
- id: reserves
  call: '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  fn: getReserves()(uint112,uint112,uint32)
  args: []
  is:
  - '102615170194498546705011428'
  - '10882956789316'
  - '1714684223'
  says: the pool's reserves
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb4ee266d39de1f72849eef84b57214a06bdc4151'
  is: '0'
  says: the pool holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b4ee266d, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit live at the block (permit-ok ok, permit-bad reverts INVALID_SIGNATURE), no 1271 selectors, LP holder's direct approve returns true; no other card for this address"
  claims: "809e740cd1a0f10c0827a141d34a54cac9429093d4fca61c86432ffc45be1dc0"
related: []
---

## What happens

LP holders of this FlamingSwap FFARM/WETH pool approve a spender by ECDSA-signed permit or by calling approve. Permit is live at the block: a test permit signed by its holder's key succeeds. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [A permit](https://etherscan.io/address/0xb4ee266d39de1f72849eef84b57214a06bdc4151#code) signed by its holder's key succeeds at the block; the same signature over another amount reverts with INVALID_SIGNATURE.
- [The pool code](https://etherscan.io/address/0xb4ee266d39de1f72849eef84b57214a06bdc4151#code) has no ERC-1271 call, so an owner with real code cannot be asked another way.
- [LP supply](https://etherscan.io/address/0xb4ee266d39de1f72849eef84b57214a06bdc4151#code): one account with no code holds all but the 1,000 units at the zero address, and can approve directly.

## Reviewer notes

### Mechanism

The pool has no verified source; factory() returns 0x190de831. Its selectors and revert strings are those of a Uniswap V2 pair: permit (0xd505accf) builds an EIP-712 digest with the holder's nonce, recovers the signer with the ecrecover precompile and reverts with UniswapV2: INVALID_SIGNATURE when the result is not the owner. The recovery's STATICCALL passes all remaining gas. At the block a permit signed by private key 1 for its own address succeeds, and the same signature over amount 2 reverts with INVALID_SIGNATURE. approve called from the LP holder 0x8435ac7c returns true. totalSupply is 33,119,103,248,729,425,705; 0x8435ac7c, which has no code, holds 33,119,103,248,729,424,705 and the zero address 1,000. The pool's FFARM and WETH balances equal its reserves. Under EIP-8151 the recovery returns nothing for a holder with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: breaks-by-itself: the recovery's STATICCALL takes all remaining gas (GAS before STATICCALL); nothing fails with nobody migrating.
- Ruled out: direct-path: approve gives the same allowance without a signature, and the LP holder's approve call succeeds at the block.
- Ruled out: path-closed: a valid permit succeeds at the block.
- Ruled out: unused-implementation: the pool has its own LP supply and FFARM and WETH balances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
