---
id: deedstrategy-24e288e9-signed-shortcut-lost
format: 2
title: DEEDSTR holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only this token's permit, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  name: DeedStrategy
  code: verified
  code_url: https://etherscan.io/address/0x24e288e97cc3eec1fe3ac645aa61a5706838b44b#code
  copies: 5
  family: 231fa8aac99842680fd918a212ab41e4
  upgradeable: 'no'
  admin: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  has: 60015afa90853d51036109d557
  says: permit calls ecrecover (address 1) with all gas and jumps to a revert unless the result is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  has: 5b63ddafbaef
  says: the revert target holds the InvalidPermit error 0xddafbaef
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-sig
  call: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  says: a permit for the owner with a signature that does not recover the owner reverts with InvalidPermit
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-body
  bytecode: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  has: 637f5e9f20600c52335f52
  says: approve keys the allowance it stores by the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  fn: name()(string)
  is: DeedStrategy
  says: the token's name on chain is DeedStrategy
  for:
  - name
- id: symbol
  call: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  fn: symbol()(string)
  is: DEEDSTR
  says: the token's symbol is DEEDSTR
  for:
  - what
- id: decimals
  call: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - evidence-3
- id: supply
  call: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1,000,000,000 tokens
  for:
  - evidence-3
  - what
  - whose
- id: owner
  call: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  fn: owner()(address)
  is: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
  says: the owner at the block
  for:
  - evidence-3
  - what
  - whose
- id: owner-code
  code: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
  is: delegation
  target: '0x7702cb554e6bfb442cb743a7df23154544a7176c'
  says: the owner is an account with an EIP-7702 delegation, which still recovers under EIP-8151
  for:
  - notes
- id: owner-nonce
  call: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  fn: nonces(address)(uint256)
  args:
  - '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
  is: 0
  says: the owner has never used permit
  for:
  - notes
- id: owner-bal
  call: '0x24e288e97cc3eec1fe3ac645aa61a5706838b44b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
  is: '1000000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - evidence-3
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-24e288e9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: permit checks ECDSA only and reverts unless the result is the holder; a direct approve still
    works and the token also gives Permit2 an unlimited allowance. INFORMATIONAL PQ-19 notice; candidate because
    judged from bytecode alone.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and reverts unless it equals owner, no 1271 (DeedStrategy.sol:3071-3141); approve keys by caller (:2868); node checks for supply/owner balance pass"
  claims: "ab128627a5306b8c08a8815cbe50cd8941b4435f05bf97d6553ddf9960a8c798"
related: []
---

## What happens

The DEEDSTR token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block its owner holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x24e288e97cc3eec1fe3ac645aa61a5706838b44b#code) calls the ecrecover precompile and reverts unless the result is the holder; the code holds no ERC-1271 selector.
- [approve](https://etherscan.io/address/0x24e288e97cc3eec1fe3ac645aa61a5706838b44b#code) sets the caller's own allowance without a signature.
- [balanceOf](https://etherscan.io/address/0x24e288e97cc3eec1fe3ac645aa61a5706838b44b#readContract) of the owner equals the total supply of 1,000,000,000 DEEDSTR.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode. permit (selector 0xd505accf) checks the deadline (reverts 0x1a15a3cc when passed), builds the EIP-712 digest with the holder's nonce, then calls address 1 (the ecrecover precompile) with all remaining gas at offset 0x98d. It subtracts the holder from the returned word and jumps to a revert with 0xddafbaef (InvalidPermit) when they differ; otherwise it bumps the nonce, stores the allowance and logs Approval. A permit call at the block with a made-up signature for the owner reverts with 0xddafbaef. approve (selector 0x095ea7b3) stores the allowance under the caller's own slot (offset 0x1de9, CALLER) and logs Approval; its only revert is for a Permit2 allowance that is not the maximum. Neither ERC-1271 selector is in the code, so a holder with real code has no signed way here; under EIP-8151 its recovery returns nothing and permit reverts. A holder with an EIP-7702 delegation still recovers. State at the block: totalSupply is 1e27 base units (18 decimals) and balanceOf(owner) is the same, so the owner, an account with an EIP-7702 delegation, holds the whole supply; nonces(owner) is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a gas amount fixed in the code: the only call to address 1 passes GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: another recovery: the sequence PUSH1 0x01 GAS STATICCALL occurs once, inside permit.
- Ruled out: an unused address: totalSupply is 1e27 and the owner holds all of it; the address is a token on its own, not a proxy or implementation.
- Ruled out: the default Permit2 allowance (the Permit2 address is a constant in approve and permit): Permit2 checks its own signatures, not this contract.
- Ruled out: other copies: the row counts 5 addresses with this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
