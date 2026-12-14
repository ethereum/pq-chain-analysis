---
id: darkexchangepair-81dade31-signed-shortcut-lost
format: 2
title: DarkExchange DARK/WETH pool's LP permit stops for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an LP holder moves its account to real code, and that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81dade312d00a029d9646ef10450b46424676811'
  name: DarkExchangePair
  project: darkexchange
  code: bytecode
  code_url: https://etherscan.io/address/0x81dade312d00a029d9646ef10450b46424676811#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set LP allowances with approve, not permit, before moving a holder's account to real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x1b8aabbea1ffe9cb9f4eb7f47ae80babda4133fb'
  file: DarkExchangeFactory.sol
  lines:
  - 136
  - 137
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, "DarkExchange: INVALID_SIGNATURE");'
  says: permit accepts only a signature that ECDSA recovers to the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x1b8aabbea1ffe9cb9f4eb7f47ae80babda4133fb'
  file: DarkExchangeFactory.sol
  line: 128
  has: 'require(deadline >= block.timestamp, "DarkExchange: EXPIRED");'
  says: permit's only other guard is its deadline
  for:
  - what
- id: approve
  source: '0x1b8aabbea1ffe9cb9f4eb7f47ae80babda4133fb'
  file: DarkExchangeFactory.sol
  lines:
  - 109
  - 110
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: pair-contract
  source: '0x1b8aabbea1ffe9cb9f4eb7f47ae80babda4133fb'
  file: DarkExchangeFactory.sol
  line: 412
  has: contract DarkExchangePair is DarkExchangeERC20 {
  says: the factory's verified source holds the pair contract
  for:
  - name
- id: team
  source: '0x1b8aabbea1ffe9cb9f4eb7f47ae80babda4133fb'
  file: DarkExchangeFactory.sol
  line: 832
  has: contract DarkExchangeFactory {
  says: the factory that created this pool names DarkExchange
  for:
  - project
- id: same-code-factory
  bytecode: '0x1b8aabbea1ffe9cb9f4eb7f47ae80babda4133fb'
  has: a2646970667358221220e4faf24da9dd059d304cc1f44dfc28cbdce9cd5e24bf3b44a98ef839cdf0524264736f6c634300060c0033
  says: the verified factory embeds pair code with this metadata hash
  for:
  - evidence-1
  - name
- id: same-code-pair
  bytecode: '0x81dade312d00a029d9646ef10450b46424676811'
  has: a2646970667358221220e4faf24da9dd059d304cc1f44dfc28cbdce9cd5e24bf3b44a98ef839cdf0524264736f6c634300060c0033
  says: this pool's code carries the same metadata hash as the pair code in the verified factory
  for:
  - evidence-1
  - name
- id: factory
  call: '0x81dade312d00a029d9646ef10450b46424676811'
  fn: factory()(address)
  args: []
  is: '0x1b8aabbea1ffe9cb9f4eb7f47ae80babda4133fb'
  says: the pool's factory is the verified DarkExchange factory
  for:
  - evidence-1
  - name
  - project
- id: getpair
  call: '0x1b8aabbea1ffe9cb9f4eb7f47ae80babda4133fb'
  fn: getPair(address,address)(address)
  args:
  - '0x3108ccfd96816f9e663baa0e8c5951d229e8c6da'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x81dade312d00a029d9646ef10450b46424676811'
  says: the factory lists this address as its DARK/WETH pair
  for:
  - name
  - what
- id: token0
  call: '0x81dade312d00a029d9646ef10450b46424676811'
  fn: token0()(address)
  args: []
  is: '0x3108ccfd96816f9e663baa0e8c5951d229e8c6da'
  says: token0 is DARK
  for:
  - what
- id: token1
  call: '0x81dade312d00a029d9646ef10450b46424676811'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH
  for:
  - what
- id: sym0
  call: '0x3108ccfd96816f9e663baa0e8c5951d229e8c6da'
  fn: symbol()(string)
  args: []
  is: DARK
  says: token0's symbol is DARK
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
- id: permit-ok
  call: '0x81dade312d00a029d9646ef10450b46424676811'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bd7192ef9083de77d8798bd9a229127678f4aec9be796a15888b7f005477781a118515280c7d9838ce0ba193ef478866465dfb8d40e8c99df8dcc838b9fb7b328'
  is: 0x
  says: a permit for owner 0x7e5f...5bdf signed with ECDSA by its key succeeds at the block
  for:
  - evidence-2
  - what
- id: permit-bad
  call: '0x81dade312d00a029d9646ef10450b46424676811'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bd7192ef9083de77d8798bd9a229127678f4aec9be796a15888b7f005477781a118515280c7d9838ce0ba193ef478866465dfb8d40e8c99df8dcc838b9fb7b328'
  reverts_with: 'DarkExchange: INVALID_SIGNATURE'
  says: the same signature over a changed amount recovers another address and the permit reverts
  for:
  - action
  - evidence-2
  - what
- id: sigstr
  bytecode: '0x81dade312d00a029d9646ef10450b46424676811'
  has: 4461726b45786368616e67653a20494e56414c49445f5349474e4154555245
  says: 'the code carries the ''DarkExchange: INVALID_SIGNATURE'' revert reason of the owner comparison'
  for:
  - evidence-2
- id: gas
  bytecode: '0x81dade312d00a029d9646ef10450b46424676811'
  has: 855afa158015620025e757
  says: the recovery's STATICCALL takes all remaining gas (GAS STATICCALL), no fixed amount
  for:
  - what
- id: no1271
  selector: '0x81dade312d00a029d9646ef10450b46424676811'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271-legacy
  bytecode: '0x81dade312d00a029d9646ef10450b46424676811'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: approve-call
  call: '0x81dade312d00a029d9646ef10450b46424676811'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x0efe62b7eca25523d75c547fdc8aa8b6086d88da'
  is: true
  says: the LP holder sets an allowance by calling approve directly
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x81dade312d00a029d9646ef10450b46424676811'
  fn: totalSupply()(uint256)
  args: []
  is: '316227766016837933'
  says: the LP supply is 316,227,766,016,837,933 units
  for:
  - evidence-3
- id: lp-holder
  call: '0x81dade312d00a029d9646ef10450b46424676811'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0efe62b7eca25523d75c547fdc8aa8b6086d88da'
  is: '316227766016836933'
  says: 0x0efe...88da holds all LP units but 1,000
  for:
  - evidence-3
- id: lp-zero
  call: '0x81dade312d00a029d9646ef10450b46424676811'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds 1,000 LP units
  for:
  - evidence-3
- id: holder-code
  code: '0x0efe62b7eca25523d75c547fdc8aa8b6086d88da'
  is: empty
  says: the LP holder's account has no code
  for:
  - evidence-3
- id: bal-dark
  call: '0x3108ccfd96816f9e663baa0e8c5951d229e8c6da'
  fn: balanceOf(address)(uint256)
  args:
  - '0x81dade312d00a029d9646ef10450b46424676811'
  is: '587435812162214858906'
  says: the pool's DARK balance
  for:
  - notes
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x81dade312d00a029d9646ef10450b46424676811'
  is: '172914881795735'
  says: the pool's WETH balance
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-81dade31, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DarkExchange DARK/WETH pool: the LP permit accepts only ECDSA, no ERC-1271; a holder whose account
    takes real code loses permit and keeps approve. INFORMATIONAL PQ-19; live. Refuter agreed; after verification
    checks of the pool''s DARK and WETH balances were added.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (DarkExchangeFactory.sol:127-138) is ECDSA-only with a deadline guard, permit-ok/permit-bad pass at the block, and approve (109-112) stays open to the LP holder"
  claims: "f7cc9b36bca947517b7a2a0f280ec120a370750cff93210b806526e8985b9b08"
related: []
---

## What happens

LP holders of this DarkExchange DARK/WETH pool approve a spender by ECDSA-signed permit or by calling approve. Permit is live: only a deadline and the signature guard it. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1b8aabbea1ffe9cb9f4eb7f47ae80babda4133fb#code) in the pool code, verified in its factory, approves only if ECDSA recovers the holder named in the call.
- [A permit](https://etherscan.io/address/0x81dade312d00a029d9646ef10450b46424676811#code) signed by its holder's key succeeds at the block; the same signature over another amount reverts.
- [LP supply](https://etherscan.io/address/0x81dade312d00a029d9646ef10450b46424676811#code): one account with no code holds all but the 1,000 units at the zero address, and can approve directly.

## Reviewer notes

### Mechanism

The pool has no verified source of its own. Its runtime code ends with the same metadata hash as the DarkExchangePair code inside its factory 0x1b8aabbe, which is verified; factory() returns it and getPair(DARK, WETH) returns this address. DarkExchangeERC20.permit (lines 127-138) checks deadline >= block.timestamp, builds the EIP-712 digest with the holder's nonce, calls ecrecover and requires a non-zero result equal to owner, then sets the allowance. The recovery's static call passes all remaining gas. approve (lines 109-112) sets the caller's own allowance. At the block a permit signed by private key 1 for its own address succeeds, the same signature over amount 2 reverts with INVALID_SIGNATURE, and approve called from the LP holder 0x0efe62b7 returns true. totalSupply is 316,227,766,016,837,933; 0x0efe62b7, which has no code, holds 316,227,766,016,836,933 and the zero address 1,000. Under EIP-8151 the recovery returns nothing for a holder with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: neither 0x1626ba7e nor 0x20c13b0b is in the code, and permit (line 137) has no other branch.
- Ruled out: breaks-by-itself: the recovery's static call passes all remaining gas (GAS before STATICCALL); nothing fails with nobody migrating.
- Ruled out: direct-path: approve (lines 109-112) gives the same allowance without a signature, and the LP holder's approve call succeeds at the block.
- Ruled out: wrong-code: the pool's code ends with the same metadata hash as the pair code inside the verified factory.
- Ruled out: path-closed: permit has no pause or phase guard; a valid signature succeeds at the block.
- Ruled out: unused-implementation: the pool has its own LP supply and DARK and WETH balances.
- Ruled out: whose: value.usd is 0, so whose stays empty; the card makes no claim about holdings or exits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
