---
id: vpool-9b91ab47-signed-shortcut-lost
format: 2
title: vaDPI holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b91ab47cefc35dbe4ddcc7983ffa1fb40795663'
  name: VPool
  code: verified
  code_url: https://etherscan.io/address/0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46#code
  proxy_of: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  copies: 28
  family: f5c88c5b5621008dce5a8e479aa13e1a
  upgradeable: 'yes'
  admin: '0xe647951b8e67247643abd45b5acb80096f561624'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x9b91ab47cefc35dbe4ddcc7983ffa1fb40795663'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  says: the address is a proxy whose implementation is the VPool code read here
  for:
  - what
- id: no-1271
  bytecode: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  file: contracts/pool/PoolERC20Permit.sol
  line: 56
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  file: contracts/pool/PoolERC20Permit.sol
  line: 57
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  file: contracts/pool/PoolERC20.sol
  line: 101
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: symbol
  call: '0x9b91ab47cefc35dbe4ddcc7983ffa1fb40795663'
  fn: symbol()(string)
  is: vaDPI
  says: the token's symbol is vaDPI
  for:
  - what
- id: supply
  call: '0x9b91ab47cefc35dbe4ddcc7983ffa1fb40795663'
  fn: totalSupply()(uint256)
  is: '34824622584278629343'
  says: 'the token has a supply here at the block: it is in use'
  for:
  - notes
- id: supply-old
  call: '0x9b91ab47cefc35dbe4ddcc7983ffa1fb40795663'
  fn: totalSupply()(uint256)
  at: 25000000
  is: '36824622479541408862'
  says: the supply was different at an earlier block, so tokens moved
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
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer==owner (PoolERC20Permit.sol:56-57), no ERC-1271 anywhere in source, direct approve (PoolERC20.sol:101) remains; fits PQ-19."
  claims: "998562553583d59ff94cd4458d900f2cd72af354e1c5224466037ad956bc6a44"
related: []
---

## What happens

The vaDPI pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to VPool. permit (contracts/pool/PoolERC20Permit.sol, lines 41-60) builds its digest, recovers the signer on line 56 and requires it to equal the holder on line 57 before setting the allowance. approve (contracts/pool/PoolERC20.sol, line 101) sets the caller's own allowance. Neither isValidSignature selector is in the implementation. Under EIP-8151 the recovery returns nothing for an account with real code, so permit refuses it; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the implementation and permit has no such branch (lines 41-60).
- Ruled out: an unused copy: totalSupply() here is nonzero at block 26,438,999 and differs at block 25,000,000, so tokens have moved.
- Ruled out: a different product from the parent card: this is the vaDPI pool (name and symbol read here), not vUSDT; only the implementation is shared.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
