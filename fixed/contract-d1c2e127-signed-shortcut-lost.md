---
id: contract-d1c2e127-signed-shortcut-lost
format: 2
title: Pool share permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  code: bytecode
  code_url: https://etherscan.io/address/0xd1c2e12741c81cf6290d6d66e1610176644c1405#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 713
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Call approve directly instead of permit once the holder's account takes real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  fn: approve(address,uint256)
  says: the code has approve, the direct call
  for:
  - action
  - evidence-1
  - what
- id: typehash
  bytecode: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 permit type hash
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: bad-sig
  call: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  data: '0xd505accf000000000000000000000000036c2bd04a751da3f9ce25312c7d0456bf99b55900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  from: '0x0000000000000000000000000000000000000bad'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the holder reverts at the signature check
  for:
  - justification
  - what
- id: approve-direct
  call: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x036c2bd04a751da3f9ce25312c7d0456bf99b559'
  is: 'true'
  says: a holder sets an allowance by calling approve directly
  for:
  - action
  - justification
- id: token0
  call: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: token1
  call: '0xedcc68cc8b6ec3ede0979f8a52835b238a272027'
  fn: symbol()(string)
  is: CROWD
  says: the pool's second token is CROWD
  for:
  - what
- id: supply
  call: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  fn: totalSupply()(uint256)
  is: '846495719433348013306'
  says: all shares
  for:
  - what
- id: bal-proxy
  call: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1ce2b94efd8f437f2a7b966d65707b475e56737e'
  is: '809741145390344884287'
  says: the shares of the largest holder, a contract
  for:
  - what
- id: bal-eoa1
  call: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  fn: balanceOf(address)(uint256)
  args:
  - '0x036c2bd04a751da3f9ce25312c7d0456bf99b559'
  is: '34746442514867780366'
  says: a second holder's shares
  for:
  - what
- id: bal-eoa2
  call: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdf9c09f9332669f6a5b06df53a342a66d7ce7667'
  is: '2008131528135347653'
  says: a third holder's shares
  for:
  - what
- id: bal-zero
  call: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: 1,000 shares are locked at the zero address; the four balances add up to all shares
  for:
  - what
- id: nonce-proxy
  call: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  fn: nonces(address)(uint256)
  args:
  - '0x1ce2b94efd8f437f2a7b966d65707b475e56737e'
  is: '0'
  says: the largest holder never used permit
  for:
  - what
- id: nonce-eoa1
  call: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  fn: nonces(address)(uint256)
  args:
  - '0x036c2bd04a751da3f9ce25312c7d0456bf99b559'
  is: '0'
  says: the second holder never used permit
  for:
  - what
- id: nonce-eoa2
  call: '0xd1c2e12741c81cf6290d6d66e1610176644c1405'
  fn: nonces(address)(uint256)
  args:
  - '0xdf9c09f9332669f6a5b06df53a342a66d7ce7667'
  is: '0'
  says: the third holder never used permit
  for:
  - what
- id: proxy-code
  code: '0x1ce2b94efd8f437f2a7b966d65707b475e56737e'
  is: contract
  says: the largest holder is a contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d1c2e127, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A CrowdDex pool of WETH and CROWD (unverified code, a Uniswap V2 copy; the factory''s getPair
    returns it): its shares have an EIP-2612 permit whose recovery gets all remaining gas and must return the owner
    (no ERC-1271), beside a direct approve. A holder whose account takes real code loses only permit: a migration
    notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. None of its four holders has used permit; a contract
    holds about 96% of the shares. A candidate: unverified code, and whose stays empty. The refuter agreed. Read
    by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit holds the EIP-2612 typehash, has no 1271 selector and reverts INVALID_SIGNATURE; approve works directly; token0/token1 and the four balances sum to totalSupply, all nonces 0"
  claims: "a21cd2cb12af55bcc3300f56cd2e742777ca26e5aa9680ec05524d473e4ac480"
related: []
---

## What happens

This pool of WETH and CROWD has shares with an ECDSA permit beside approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. None of its four holders has used permit, and a contract holds about 96% of the shares.

## Evidence

- The [code](https://etherscan.io/address/0xd1c2e12741c81cf6290d6d66e1610176644c1405#code) has permit with the standard permit type hash and no ERC-1271 call, beside approve.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair code (CrowdDex LP Token, CLP; token0 WETH, token1 CROWD; factory 0xc2de7ee0...). permit (0xd505accf) hashes the EIP-2612 PERMIT_TYPEHASH (PUSH32 at pc 5464), calls the ecrecover precompile with all remaining gas (GAS before STATICCALL at pc 5725) and requires a non-zero result equal to the owner argument, else reverts 'UniswapV2: INVALID_SIGNATURE'. No ERC-1271 selector (0x1626ba7e or 0x20c13b0b) is in the code. Under EIP-8151 an owner whose account has real code recovers nothing, so permit fails for it; approve (0x095ea7b3) by a direct call still sets the allowance. The pair's verify/isVerified gate ('caller is not verified') does not sit on permit or approve: a permit with a bad signature from an unverified caller reaches the signature check, and approve from a holder succeeds. Shares: an ERC1967 proxy (0x1ce2b94e..., 680 bytes of real code, implementation 0xad14da4f...) holds 809.74 of 846.50; two EOAs hold 34.75 and 2.01; 1,000 wei sit at the zero address. Their sum equals totalSupply, and every permit nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount for the recovery: the call forwards all remaining gas (GAS opcode before the STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a locked path: approve and transfer stay direct calls; approve from a holder succeeds at the block.
- Ruled out: a verification gate on permit: a permit from an unverified caller with a bad signature reverts with INVALID_SIGNATURE, so it reaches the signature check.
- Ruled out: other copies: the dossier lists none; the family has one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
