---
id: anyswapv5erc20-4e840aad-signed-shortcut-lost
format: 2
title: anySPELL permit and transferWithPermit stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed paths; approve and transfer stay
  open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  name: AnyswapV5ERC20
  code: verified
  code_url: https://etherscan.io/address/0x4e840aadd28da189b9906674b4afcb77c128d9ea#code
  copies: 136
  family: 2a50f3ee8b70086917b9e445154ef075
  upgradeable: 'no'
  admin: '0x765277eebeca2e31912c9946eae1021199b39c61'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  file: AnyswapV5ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  line: 473
  for:
  - evidence-1
  - what
- id: permit-set
  source: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  file: AnyswapV5ERC20.sol
  has: allowance[target][spender] = value;
  says: a valid permit sets the target's allowance
  line: 476
  for:
  - what
- id: twp-req
  source: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  file: AnyswapV5ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  line: 492
  for:
  - evidence-1
  - what
- id: twp-move
  source: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  file: AnyswapV5ERC20.sol
  has: balanceOf[target] = balance - value;
  says: a valid transferWithPermit moves the target's tokens
  lines:
  - 499
  - 500
  for:
  - what
- id: verify712
  source: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  file: AnyswapV5ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  lines:
  - 512
  - 513
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  file: AnyswapV5ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  lines:
  - 518
  - 519
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  file: AnyswapV5ERC20.sol
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  lines:
  - 431
  - 433
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  file: AnyswapV5ERC20.sol
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  lines:
  - 533
  - 540
  for:
  - action
  - evidence-1
  - justification
  - what
- id: underlying
  call: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  fn: underlying()(address)
  is: '0x090185f2135308BaD17527004364eBcC2D37e5F6'
  says: the token wraps 0x090185f2...e5f6
  for:
  - what
- id: underlying-symbol
  call: '0x090185f2135308bad17527004364ebcc2d37e5f6'
  fn: symbol()(string)
  is: SPELL
  says: the wrapped token is SPELL
  for:
  - what
- id: symbol
  call: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  fn: symbol()(string)
  is: anySPELL
  says: the token's symbol
  for:
  - notes
- id: backing
  call: '0x090185f2135308bad17527004364ebcc2d37e5f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  is: '2729592250489198136131529415'
  says: the token holds 2.73 billion SPELL at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  fn: totalSupply()(uint256)
  is: '0'
  says: no anySPELL is outstanding at the block
  for:
  - evidence-2
  - what
- id: supply-14m
  call: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  fn: totalSupply()(uint256)
  is: '0'
  says: no anySPELL was outstanding at block 14,000,000
  at: 14000000
  for:
  - what
- id: supply-18m
  call: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  fn: totalSupply()(uint256)
  is: '0'
  says: no anySPELL was outstanding at block 18,000,000
  at: 18000000
  for:
  - what
- id: no-1271
  bytecode: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x4e840aadd28da189b9906674b4afcb77c128d9ea'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithPermit require ecrecover to equal the target (AnyswapV5ERC20.sol:473, 492, 512, 518) while approve and transfer stay direct; no ERC-1271 or pause path."
  claims: "9149cad421109974096e56dc83a08562ba8ec234b21dbe1efe069055dc5f9dd0"
related: []
---

## What happens

This token wraps SPELL and has no supply at the block, though it holds SPELL. Holders approve or move tokens by ECDSA signature, or by calling approve and transfer directly. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x4e840aadd28da189b9906674b4afcb77c128d9ea#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The token](https://etherscan.io/address/0x4e840aadd28da189b9906674b4afcb77c128d9ea#readContract) has no anySPELL outstanding and holds 2.73 billion SPELL.

## Reviewer notes

### Mechanism

permit (lines 461-478) and transferWithPermit (480-504) require verifyEIP712 or verifyPersonalSign (506-520): each calls ecrecover and requires a non-zero result equal to the target named in the call, then sets the allowance or moves the target's balance. Under EIP-8151 both revert for a target whose account has real code; an EIP-7702 delegation still recovers. approve (431-437) and transfer (533-543) act for msg.sender unsigned. Same code hash as the parent card's family; this deployment is anySPELL over SPELL with zero supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: an ERC-1271 path: both checks call only ecrecover; neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: none read; not upgradeable.
- Ruled out: other copies of this code (136) are their own rows; the parent card is a different token (anySCLP) with supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
