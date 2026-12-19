---
id: contract-4cf866df-signed-shortcut-lost
format: 2
title: LP token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72'
  code: bytecode
  code_url: https://etherscan.io/address/0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72#code
  copies: 6
  family: b259554e10bbcbee0fc23069117dd836
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell liquidity providers to use approve instead of permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the LP token has an EIP-2612 permit
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72'
  has: 855afa158015611a7b573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b03811615801590611ab15750886001600160a01b0316816001600160a01b0316145b611b02
  says: permit calls the recovery precompile with all gas and requires the recovered address to be non-zero and
    equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-sig
  call: '0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a permit whose signature does not recover to the owner reverts
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: approve
  selector: '0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72'
  fn: approve(address,uint256)
  says: the LP token has approve
  for:
  - evidence-2
- id: approve-call
  call: '0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: an account calling approve directly, with no signature, succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pair
  call: '0xa79fe9641cb2ee2a071b3c7fa991294b48adc0d6'
  fn: allPairs(uint256)(address)
  args:
  - '0'
  is: '0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72'
  says: the address is a pair created by its factory
  for:
  - what
- id: token0-symbol
  call: '0x52b69d1e5963ce6fd9bfbd00d913d2354f9dc66d'
  fn: symbol()(string)
  is: fwWETH
  says: token0's symbol is fwWETH
  for:
  - what
- id: token0
  call: '0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72'
  fn: token0()(address)
  is: '0x52b69d1e5963ce6fd9bfbd00d913d2354f9dc66d'
  says: token0 is 0x52b69d1e
  for:
  - notes
- id: token1
  call: '0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH
  for:
  - what
- id: supply
  call: '0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72'
  fn: totalSupply()(uint256)
  is: 1000
  says: the LP supply is 1,000 units
  for:
  - what
- id: zero-lp
  call: '0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the whole supply, the locked minimum liquidity
  for:
  - what
- id: mint-open
  call: '0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72'
  fn: mint(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'UniswapV2: INSUFFICIENT_LIQUIDITY_MINTED'
  says: mint from an arbitrary caller fails only for want of deposited tokens, so anyone who deposits can mint LP
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4cf866df, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: fwWETH-WETH V2-style pair (unverified): LP permit ECDSA only, approve direct; dormant (no LP
    holder, anyone can mint). PQ-19 INFORMATIONAL candidate. 5 other copies not judged here. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show the LP permit requires ecrecover to return the owner, no 1271; approve works; dormant path (no LP holder, anyone can mint) stated. Candidate on bytecode; PQ-19 INFORMATIONAL fits."
  claims: "b01c40172ff706db64744fa6a9b265598925d7a8976276dda5a60e8f7639da4a"
related: []
---

## What happens

This fwWETH-WETH pair's LP permit requires the ECDSA signer to be the owner. No one holds LP today (all 1,000 units sit at the zero address); anyone adding liquidity becomes a holder. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72#code) has permit, which reverts with INVALID_SIGNATURE unless the recovered address is the owner.
- The same [bytecode](https://etherscan.io/address/0x4cf866dfd3d4e315bf8f7a645e1bde925a83bb72#code) has approve, which a holder calls directly with no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (name 'Uniswap V2', symbol 'UNI-V2'), the only pair of factory 0xa79fe964 (allPairs(0)); token0 fwWETH 0x52b69d1e, token1 WETH. permit (0xd505accf) builds the EIP-712 digest with the standard PERMIT_TYPEHASH and the stored DOMAIN_SEPARATOR, increments nonces[owner], calls the ecrecover precompile forwarding all gas (GAS before STATICCALL), and requires the result to be non-zero and equal to the owner argument, else it reverts 'UniswapV2: INVALID_SIGNATURE'; a permit with a made-up signature reverts with that text at the block. approve (0x095ea7b3) sets the caller's allowance directly. State at the block: totalSupply 1,000, all held by the zero address (the minimum liquidity), reserves 931 and 1,079 base units, last update 2026-09-15. Because permit requires a non-zero recovered address, the zero address cannot use it, so the path has no user today. mint(address) is open to any caller: called from 0x...dEaD with nothing deposited it reverts only with INSUFFICIENT_LIQUIDITY_MINTED, so anyone who deposits both tokens receives LP and can use permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode; the recovered address is compared directly with the owner argument.
- Ruled out: Fixed gas: the precompile call forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: A path closed for good: the LP supply is only the locked minimum today, but mint is open to any caller, so a new liquidity provider reopens permit; the card states the dormancy.
- Ruled out: Unused implementation: the address is an initialized pair (factory, token0 and token1 set, reserves held) and the factory lists it as its pair 0.
- Ruled out: Copies: the study counts 5 other addresses with the same code; each has its own state and is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
