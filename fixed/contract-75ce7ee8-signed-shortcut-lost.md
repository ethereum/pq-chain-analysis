---
id: contract-75ce7ee8-signed-shortcut-lost
format: 2
title: LP holders of this WETH/USDT pair lose permit if they move to real code
status: candidate
severity: INFORMATIONAL
justification: 'A notice: a holder whose account takes real code loses permit only; approve still works for it.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  code: bytecode
  code_url: https://etherscan.io/address/0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set allowances with approve, not permit, before moving an LP holder's account to real code.
evidence_level: bytecode
checks:
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: Uniswap V2's factory lists another address as its WETH/USDT pair
  for:
  - what
- id: factory
  call: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: the pair names Uniswap V2's factory as its factory
  for:
  - what
- id: token0
  call: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is USDT
  for:
  - what
- id: permit-ok
  call: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b2b8cd382c397a79b84a623ad8930e82439da48190debd8265a6c361419566a6a6b4c9578b00ee52c0e49d8d72202c5b2cf37fb2b88ac9a56246d18dee40882aa'
  is: 0x
  says: a permit for owner 0x7e5f...5bdf signed with ECDSA by its key succeeds at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b2b8cd382c397a79b84a623ad8930e82439da48190debd8265a6c361419566a6a6b4c9578b00ee52c0e49d8d72202c5b2cf37fb2b88ac9a56246d18dee40882aa'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature over a changed amount recovers another address and the permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigstr
  bytecode: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code carries the ''UniswapV2: INVALID_SIGNATURE'' revert reason of the owner comparison'
  for:
  - evidence-1
- id: expired
  bytecode: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  has: '4284101561'
  says: permit's first guard compares the deadline with the block timestamp (TIMESTAMP DUP5 LT ISZERO PUSH2) before
    the EXPIRED revert
  for:
  - what
- id: gas
  bytecode: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  has: 5afa15801561213b57
  says: the recovery's STATICCALL takes all remaining gas (GAS STATICCALL), no fixed amount
  for:
  - notes
- id: no1271
  selector: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: no1271-legacy
  bytecode: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-2
- id: approve
  call: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x23dfdaf227ee54d9596263775785bbbe9ea0917d'
  is: true
  says: an LP holder sets an allowance by calling approve directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  fn: totalSupply()(uint256)
  is: 2502255
  says: the LP supply is 2,502,255 units
  for:
  - evidence-3
- id: lp-dep
  call: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23dfdaf227ee54d9596263775785bbbe9ea0917d'
  is: 2501255
  says: 0x23df...917d holds 2,501,255 LP units
  for:
  - evidence-3
- id: lp-zero
  call: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds 1,000 LP units
  for:
  - evidence-3
- id: dep-code
  code: '0x23dfdaf227ee54d9596263775785bbbe9ea0917d'
  is: empty
  says: the main LP holder's account has no code
  for:
  - evidence-3
- id: digest
  bytecode: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 PERMIT_TYPEHASH struct
  for:
  - notes
- id: prefix
  bytecode: '0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898'
  has: 7f1901000000000000000000000000000000000000000000000000000000000000
  says: and builds the EIP-712 digest with the 0x1901 prefix
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-75ce7ee8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the address runs a modified copy of Uniswap V2 pair code (12,245 bytes vs 11,293, with
    setFee and an owner-only function that swap checks); the card should say ''a modified copy of Uniswap V2 pair
    code'' rather than ''runs Uniswap V2 pair code'' (the card was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified WETH/USDT pair running modified Uniswap V2 pair code (not the factory''s pair): the LP
    permit accepts only ECDSA, no ERC-1271; a holder whose account takes real code loses permit and keeps approve.
    INFORMATIONAL PQ-19 candidate; live. The refuter''s objection was applied: the card now says the code is a modified
    copy.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad show live ECDSA permit with only a deadline guard; no 1271 selectors; approve from the EOA holder succeeds; LP balances and getPair match"
  claims: "e4c574d522493884ade1d2057e7482b34aea7e65a056e50e279b3ab7afce8657"
related: []
---

## What happens

This WETH/USDT pair runs modified Uniswap V2 pair code and is not the pair Uniswap's factory lists. Its LP holders approve a spender by an ECDSA-signed permit or by calling approve. Permit is live, guarded only by a deadline and the signature; a holder whose account takes real code loses it.

## Evidence

- [permit](https://etherscan.io/address/0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898#code) approves only when ECDSA recovers the owner: a signed call succeeds, the same with a changed amount reverts.
- [The code](https://etherscan.io/address/0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898#code) has no ERC-1271 check; approve sets an allowance by a direct call.
- [LP supply](https://etherscan.io/address/0x75ce7ee80b47b21cb43ec1f0bc4a614590bb6898#code): an account with no code holds 2,501,255 of 2,502,255 units; 1,000 sit at the zero address.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf, body at 0x1f6b) reverts 'UniswapV2: EXPIRED' when the deadline has passed, increments the owner's nonce, hashes the PERMIT_TYPEHASH struct under the stored DOMAIN_SEPARATOR, calls the recovery forwarding all gas, and requires a non-zero recovered address equal to the owner, else 'UniswapV2: INVALID_SIGNATURE'; then it sets the allowance. At the block a permit signed by private key 1 for its own address succeeds, and the same signature with a changed amount reverts with INVALID_SIGNATURE. approve, called from the main LP holder, returns true. Neither ERC-1271 selector is in the code. totalSupply is 2,502,255; the account 0x23df...917d, which has no code, holds 2,501,255 and the zero address 1,000.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the static call passes all remaining gas (GAS before STATICCALL), so nothing breaks under the change with nobody migrating.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: that this is Uniswap's own WETH/USDT pair: the factory's getPair returns 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852, another address.
- Ruled out: a closed path: permit has no pause or phase guard; a valid signature succeeds at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
