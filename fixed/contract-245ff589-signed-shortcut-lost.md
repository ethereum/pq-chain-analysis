---
id: contract-245ff589-signed-shortcut-lost
format: 2
title: Liquidity token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; that holder can still approve the router with a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x245ff5894b632ebfc07c27ec0f4e76ebc2978ffc'
  code: bytecode
  code_url: https://etherscan.io/address/0x245ff5894b632ebfc07c27ec0f4e76ebc2978ffc#code
  copies: 10
  family: 83a217aea9da0440eb9eba1fc5d0137f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve the router with a direct approve call, not a permit signature, once a holder account moves to real
  code.
evidence_level: bytecode
checks:
- id: code
  code: '0x245ff5894b632ebfc07c27ec0f4e76ebc2978ffc'
  is: contract
  bytes: 17729
  says: the address runs its own code of 17,729 bytes
  for:
  - notes
- id: cmp
  bytecode: '0x245ff5894b632ebfc07c27ec0f4e76ebc2978ffc'
  has: 8116158015906132c45750886001600160a01b0316816001600160a01b031614
  says: the recovered address must be non-zero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: badsig-text
  bytecode: '0x245ff5894b632ebfc07c27ec0f4e76ebc2978ffc'
  has: 45746865724f533a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text ''EtherOS: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: no1271
  bytecode: '0x245ff5894b632ebfc07c27ec0f4e76ebc2978ffc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: router
  call: '0x5fafebc51e0b2f4ce6b8fc95e2f4cfe2f15cfdc9'
  fn: router()(address)
  is: '0x21cF0E184B380cD0BC9FE69b20aB564d8817C100'
  says: the pair's factory names router 0x21cf0e18
  for:
  - action
  - what
- id: bad-sig
  call: '0x245ff5894b632ebfc07c27ec0f4e76ebc2978ffc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x21cF0E184B380cD0BC9FE69b20aB564d8817C100'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'EtherOS: INVALID_SIGNATURE'
  says: a permit to the router with a wrong signature fails on the signature check
  for:
  - what
- id: permit-forbid
  call: '0x245ff5894b632ebfc07c27ec0f4e76ebc2978ffc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'EtherOSPair: FORBIDDEN'
  says: a permit to any spender other than the router is refused
  for:
  - what
- id: approve-ok
  call: '0x245ff5894b632ebfc07c27ec0f4e76ebc2978ffc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x21cF0E184B380cD0BC9FE69b20aB564d8817C100'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can approve the router by a direct call
  for:
  - action
  - justification
  - what
- id: approve-forbid
  call: '0x245ff5894b632ebfc07c27ec0f4e76ebc2978ffc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'EtherOSPair: FORBIDDEN'
  says: a direct approve to any other spender is refused too
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-245ff589, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified OS-LP pair: permit accepts only an ECDSA signature recovering the owner; approve stays
    direct (both only to the factory router). PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode. Refuter
    agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered signer with owner (0x32a4), has no 1626ba7e; node: bad permit reverts INVALID_SIGNATURE, direct approve to router 0x21cf0e18 returns true"
  claims: "5108e05b8f1a3ab418d4e24106f74ad6469d57cd36fcfec4775c52f3110f4898"
related: []
---

## What happens

This trading pair lets a holder of its liquidity token approve the exchange's router by an ECDSA permit signature or by a direct approve call; both accept only the router as spender. A holder whose account takes real code loses the permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x245ff5894b632ebfc07c27ec0f4e76ebc2978ffc#code) recovers the permit signer and requires it to equal the owner named in the call, with no ERC-1271 path.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (name OS, symbol OS-LP; factory 0x5fafebc5 in slot 1, token0 0xb7a0f33a, token1 WETH). permit (0xd505accf) checks the deadline, then calls the factory's router() and requires the spender to equal it (else 'EtherOSPair: FORBIDDEN'), increments nonces[owner] (slot 5), builds the EIP-712 digest with the standard permit typehash, recovers through STATICCALL with all remaining gas (offset 0x327b), and requires the result to be non-zero and equal to the owner argument (0x32a4-0x32c3), else 'EtherOS: INVALID_SIGNATURE'. approve (0x095ea7b3) applies the same router-only spender rule to msg.sender's allowance, so the holder can grant the router the same allowance directly. The code holds no isValidSignature selector, so a holder with real code has no signed path.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: fixed gas: the recovery forwards all remaining gas (GAS STATICCALL at 0x327b).
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor a call to it is in the code.
- Ruled out: a lost act: approve from the holder with the router as spender succeeds at the block, so the direct path stays open.
- Ruled out: proxy or upgrade: the address runs its own 17,729 bytes with no delegatecall (scan); the scaffold reads it as not upgradeable.
- Ruled out: use: the dossier lists no transactions to this address in the 90 days to the block; 9 other addresses run this code and each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
