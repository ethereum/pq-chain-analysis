---
id: vpool-c14900df-signed-shortcut-lost
format: 2
title: vaFRAX holders whose accounts take real code lose permit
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
  address: '0xc14900dfb1aa54e7674e1ecf9ce02b3b35157ba5'
  name: VPool
  code: verified
  code_url: https://etherscan.io/address/0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46#code
  proxy_of: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  copies: 28
  family: f5c88c5b5621008dce5a8e479aa13e1a
  upgradeable: 'yes'
  admin: '0xe647951b8e67247643abd45b5acb80096f561624'
value:
  usd: 598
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
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: symbol
  call: '0xc14900dfb1aa54e7674e1ecf9ce02b3b35157ba5'
  fn: symbol()(string)
  is: vaFRAX
  says: this token's symbol is vaFRAX
  for:
  - what
- id: supply
  call: '0xc14900dfb1aa54e7674e1ecf9ce02b3b35157ba5'
  fn: totalSupply()(uint256)
  is: 16892896879735488285883
  says: the token has a supply at this address
  for:
  - what
- id: supply-early
  call: '0xc14900dfb1aa54e7674e1ecf9ce02b3b35157ba5'
  fn: totalSupply()(uint256)
  at: 24000000
  is: 1995427569038764739206241
  says: the supply was larger at block 24,000,000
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (PoolERC20Permit.sol:56-57), no ERC-1271 selector in code, and direct approve (PoolERC20.sol:101) remains; fits PQ-19."
  claims: "56dddae69ac2dfc78c3a32c1b13f9b7f2a48e2d45781510f85d7fe8a6912287e"
related: []
---

## What happens

The vaFRAX pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply is nonzero but far below block 24,000,000.

## Evidence

- [permit](https://etherscan.io/address/0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/pool/PoolERC20Permit.sol, line 41) builds its digest and recovers the signer on line 56 with ECDSA; the recovered address must equal the holder (line 57) before the allowance is set. approve (PoolERC20.sol line 101) sets the caller's own allowance. Neither isValidSignature selector is in the implementation. Under EIP-8151 recovery returns nothing for an account with real code; a delegated account still recovers. This address is a proxy to the same implementation as the parent card's token (vpool-ba680a90), with its own name vaFRAX Pool and its own supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the implementation.
- Ruled out: an unused copy: the supply is nonzero at the pinned block, so tokens exist here (this token is vaFRAX, not the parent's vUSDT).
- Ruled out: another signed function: no other recover is cited; only permit was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
