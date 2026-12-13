---
id: vpool-252c805e-signed-shortcut-lost
format: 2
title: veLINK-DAI pool holders whose accounts take real code lose permit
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
  address: '0x252c805e999115158174dfc997bf5c1342aadff2'
  name: VPool
  code: verified
  code_url: https://etherscan.io/address/0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46#code
  proxy_of: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  copies: 28
  family: f5c88c5b5621008dce5a8e479aa13e1a
  upgradeable: 'yes'
  admin: '0xe647951b8e67247643abd45b5acb80096f561624'
value:
  usd: 1612
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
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
- id: approve-body
  source: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  file: contracts/pool/PoolERC20.sol
  line: 101
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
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
- id: name
  call: '0x252c805e999115158174dfc997bf5c1342aadff2'
  fn: name()(string)
  is: veLINK-DAI Earn Pool
  says: this address is the veLINK-DAI Earn Pool token
  for:
  - what
- id: supply
  call: '0x252c805e999115158174dfc997bf5c1342aadff2'
  fn: totalSupply()(uint256)
  is: '176021590370000054034'
  says: the token has a supply at the block
  for:
  - what
- id: supply-old
  call: '0x252c805e999115158174dfc997bf5c1342aadff2'
  fn: totalSupply()(uint256)
  at: 25000000
  is: '176021590370000054034'
  says: the supply was the same at block 25,000,000
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (PoolERC20Permit.sol:56-57) with no ERC-1271 path; direct approve (PoolERC20.sol:101) remains, matching PQ-19."
  claims: "7f5b108262b77543cbc35913060e4631f5eac23769234eac564d9db97a422a40"
related: []
---

## What happens

The veLINK-DAI pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its supply has not changed since block 25,000,000.

## Evidence

- [permit](https://etherscan.io/address/0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

This address is an EIP-1967 proxy whose implementation is the VPool code behind the filed vUSDT card. permit (PoolERC20Permit.sol, line 41) recovers the signer on line 56 and requires it to equal the holder on line 57 before setting the allowance. approve (PoolERC20.sol, line 101) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: a different product from the parent: this address is the veLINK-DAI pool, with its own supply; only the implementation code is shared.
- Ruled out: an unused copy: it holds a supply, though that supply has not moved since block 25,000,000.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
