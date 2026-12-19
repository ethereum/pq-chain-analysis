---
id: contract-c51d3287-signed-shortcut-lost
format: 2
title: Sense Space pool shares lose permit for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Holders who move to real code lose only signed approvals; approve still works, so it is a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b'
  code: bytecode
  code_url: https://etherscan.io/address/0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b#code
  copies: 15
  family: 3b7495d12526b593e3def427cead5522
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve, not permit, before moving a share-holding account to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b'
  has: 5afa1580156118b5573d6000803e3d6000fd5b5050604051601f19015191506118f790506001600160a01b038216158015906118ef57508b6001600160a01b0316826001600160a01b0316145b6101f861211056
  says: permit calls ecrecover with all gas, requires a nonzero signer equal to the owner, else error 504
  for:
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b'
  data: '0xd505accf000000000000000000000000189e6b971f608a2c173e1f77c8c06a676984cb110000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bd014c3f50bf93ef64076b1338e47bc323188e8e6809dd0abe886bdc8f5c79c127afc1b217bb5434f335c10ddb57f0228d0cb1224ef1c07aee22ac4458e1e4ae4'
  is: 0x
  says: 'a permit signed by a fresh key succeeds at the block: nothing pauses the signed path'
  for:
  - what
- id: bad-sig
  call: '0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b'
  data: '0xd505accf000000000000000000000000189e6b971f608a2c173e1f77c8c06a676984cb110000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x189e6b971f608a2c173e1f77c8c06a676984cb11':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: BAL#504
  says: with the owner given code that answers the ERC-1271 magic value, a wrong signature is still refused
  for:
  - evidence-1
- id: no1271
  call: '0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b'
  data: '0xd505accf000000000000000000000000189e6b971f608a2c173e1f77c8c06a676984cb110000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bd014c3f50bf93ef64076b1338e47bc323188e8e6809dd0abe886bdc8f5c79c127afc1b217bb5434f335c10ddb57f0228d0cb1224ef1c07aee22ac4458e1e4ae4'
  override:
    '0x189e6b971f608a2c173e1f77c8c06a676984cb11':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: 0x
  says: 'today the owner''s own ECDSA signature passes even when its account has code: permit recovers, it never
    asks the account'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271-sel
  selector: '0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: approve
  call: '0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x189E6b971f608A2C173E1F77C8C06A676984Cb11'
  is: true
  says: a holder sets an allowance by calling approve itself, without a signature
  for:
  - action
  - justification
  - what
- id: name
  call: '0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b'
  fn: name()(string)
  is: Sense Space 1st May 2023 ag-wrapper-sanFRAX_EUR Sense Principal Token, A17
  says: the token names itself a Sense Space pool for a 1 May 2023 principal token
  for:
  - what
- id: pool
  call: '0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b'
  fn: getVault()(address)
  is: '0xBA12222222228d8Ba445958a75a0704d566BF2C8'
  says: the pool trades through the Balancer V2 Vault
  for:
  - what
- id: supply
  call: '0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b'
  fn: totalSupply()(uint256)
  is: 1000000
  says: total share supply is 1,000,000 base units
  for:
  - evidence-2
  - what
- id: zero-bal
  call: '0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000000
  says: 'the whole supply sits at the zero address: no account holds shares'
  for:
  - evidence-2
  - what
- id: join-closed
  call: '0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b'
  data: '0xd5c096c4c51d3287a8c20dc865df7b5da6f5b2d596ee694b00020000000000000000048f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000105dcb700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000608fe0000000000000000000000000000000000000000000000000000000000091c5c00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000003e8'
  from: '0xBA12222222228d8Ba445958a75a0704d566BF2C8'
  reverts_with: SNS#105
  says: a join sent by the Vault reverts with the pool's past-maturity error
  for:
  - evidence-2
  - what
- id: maturity
  call: '0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b'
  fn: maturity()(uint256)
  is: 1682899200
  says: maturity is 2023-05-01, before the block
  for:
  - evidence-2
  - what
- id: maturity-const
  bytecode: '0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b'
  has: 7f00000000000000000000000000000000000000000000000000000000644f0100
  says: maturity is a constant pushed by the code, which no function can change
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c51d3287, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Matured Sense Space pool on Balancer V2 (unverified, judged from bytecode and probe calls): its share
    token''s permit accepts only an ECDSA v, r, s signature, no ERC-1271 (a wrong signature stays refused with ERC-1271
    code at the owner); a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19
    candidate; dormant (the zero address holds the whole supply and joins revert since maturity; a question stays
    on fee shares). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers only (ecdsa bytecode, bad-sig, no1271) beside a working approve; dormant state stated from supply, zero-bal, join-closed and maturity checks"
  claims: "2303d26c2ac377d38f06af91017db652ae392937e880d31a59bf8ba332434291"
related: []
---

## What happens

This matured Sense Space pool token lets a share holder approve a spender by ECDSA signature (permit) or by calling approve. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. Dormant: only the zero address holds shares, and joins closed at maturity.

## Evidence

- [permit](https://etherscan.io/address/0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b#code) accepts only an ecrecover result equal to the owner; an owner answering ERC-1271 is refused.
- [The token](https://etherscan.io/address/0xc51d3287a8c20dc865df7b5da6f5b2d596ee694b#code): all supply sits at the zero address; joins revert since maturity (1 May 2023).

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode. permit(owner,spender,value,deadline,v,r,s) (selector 0xd505accf) builds the EIP-712 digest with the standard Permit typehash and the owner's nonce, calls the ecrecover precompile with all gas (GAS, STATICCALL at 0x18a4), and requires signer != 0 and signer == owner, else it reverts BAL#504; then it bumps the nonce (mapping at slot 6) and sets the allowance. No call goes to the owner, and the ERC-1271 selector is absent. A valid signature from a fresh key passes at the block, so no flag or pause guards permit. approve and increaseAllowance let a holder set the same allowance by its own call. The pool is registered with the Balancer V2 Vault (getPoolId, getVault). Maturity 1682899200 (2023-05-01) is a constant in the code; a join from the Vault reverts SNS#105, which the Space source names POOL_PAST_MATURITY. All 1,000,000 base units of supply sit at the zero address (the minimum locked at the first join).

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: ERC-1271 for owners with code: with the owner given code that returns the ERC-1271 magic value for any call, permit with a wrong signature still reverts BAL#504.
- Ruled out: a fixed gas amount: the ecrecover call forwards all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed path: permit still runs at the block for a valid signature, and nothing pauses it; only the absence of holders makes it dormant.
- Ruled out: an implementation used by proxies: the address is itself a pool registered with the Balancer Vault under its own pool id. The other 14 addresses of its code family were not examined.

### Questions

- Can pool shares still be minted after maturity? In the Space source, a Vault exit mints protocol-fee shares to Balancer's fee collector when fees are enabled, and the collector's owner could pass them to an account; whether fees are enabled for this pool was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
