---
id: contract-9147888b-signed-shortcut-lost
format: 2
title: DARWIN-LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9147888b99e13fdde93d508ef2877f89c9fb0205'
  project: darwinswap
  code: bytecode
  code_url: https://etherscan.io/address/0x9147888b99e13fdde93d508ef2877f89c9fb0205#code
  copies: 1
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x9147888b99e13fdde93d508ef2877f89c9fb0205'
  has: 60019060a0016020604051602081039080840390855afa
  says: permit staticcalls the ecrecover precompile 0x01 with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x9147888b99e13fdde93d508ef2877f89c9fb0205'
  has: 6001600160a01b038116158015906119ff5750886001600160a01b0316816001600160a01b0316145b611a4b57
  says: the recovered address must be non-zero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x9147888b99e13fdde93d508ef2877f89c9fb0205'
  has: 44617277696e537761703a20494e56414c49445f5349474e4154555245
  says: 'a mismatch reverts with ''DarwinSwap: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: typehash
  bytecode: '0x9147888b99e13fdde93d508ef2877f89c9fb0205'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit type
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x9147888b99e13fdde93d508ef2877f89c9fb0205'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9147888b99e13fdde93d508ef2877f89c9fb0205'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x9147888b99e13fdde93d508ef2877f89c9fb0205'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9147888b99e13fdde93d508ef2877f89c9fb0205'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0x9147888b99e13fdde93d508ef2877f89c9fb0205'
  fn: symbol()(string)
  is: DARWIN-LP
  says: the token's symbol is DARWIN-LP
  for:
  - what
- id: name
  call: '0x9147888b99e13fdde93d508ef2877f89c9fb0205'
  fn: name()(string)
  is: DarwinSwap Pair
  says: the contract names itself a DarwinSwap pair
  for:
  - project
- id: supply
  call: '0x9147888b99e13fdde93d508ef2877f89c9fb0205'
  fn: totalSupply()(uint256)
  is: '40804411526'
  says: 'the LP token has a supply at this address: it is in use here'
  for:
  - what
- id: token0
  call: '0x9147888b99e13fdde93d508ef2877f89c9fb0205'
  fn: token0()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: token0 is USDC
  for:
  - what
- id: token1
  call: '0x9147888b99e13fdde93d508ef2877f89c9fb0205'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token1 is WETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9147888b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DarwinSwap USDC/WETH pair (unverified): permit requires a non-zero recovered holder (DarwinSwap:
    INVALID_SIGNATURE), no ERC-1271; approve stays open. PQ-19, candidate on bytecode. INFORMATIONAL (re-rated from
    LOW). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode holds permit's ecrecover staticcall, non-zero owner match and INVALID_SIGNATURE revert with no 1271 selector; direct approve returns true for any caller"
  claims: "4b98dfbbb3e057136ed657f6ccd4a01ec886d45d3027b2d6f416868bfa58b069"
related: []
---

## What happens

The DARWIN-LP token of this USDC/WETH pair lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9147888b99e13fdde93d508ef2877f89c9fb0205#code) recovers the signer with ECDSA and requires it to equal the holder; the code holds no ERC-1271 selector.
- [approve](https://etherscan.io/address/0x9147888b99e13fdde93d508ef2877f89c9fb0205#code) is in the code as a direct call of the holder, with no signature.

## Reviewer notes

### Mechanism

The code is unverified; read from its bytecode. permit (selector d505accf) checks the deadline (revert 'DarwinSwap: EXPIRED'), loads and increments nonces[owner], hashes PERMIT_TYPEHASH with owner, spender, value, nonce and deadline, prefixes 0x1901 and DOMAIN_SEPARATOR, and staticcalls precompile 0x01 with all remaining gas (offset 0x19a2-0x19b8). The recovered address must be non-zero and equal to owner (offset 0x19d7-0x1a03), else it reverts 'DarwinSwap: INVALID_SIGNATURE'; then the allowance is set. Neither isValidSignature selector is in the code, so an owner with real code is never asked. approve (095ea7b3) sets the caller's own allowance. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to precompile 0x01 forwards GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: an unused address: totalSupply is 40,804,411,526 base units and the pair holds USDC and WETH reserves at the block.
- Ruled out: a proxy: the code is a full Uniswap V2 style pair; its three delegatecalls go to the constant library 0x34e293e2fe4a2cd93aa1272c58eb0f311ddb717a (selector 20524793, near a transfer(address,uint256) call), not to a stored implementation. That library's code could not be read through the gateway (the node answered 503), so whether it recovers signatures itself is not read here; the scanner counted one recovery in this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
