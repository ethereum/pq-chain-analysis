---
id: vpool-a8b607aa-signed-shortcut-lost
format: 2
title: vaUSDC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8b607aa09b6a2e306f93e74c282fb13f6a80452'
  name: VPool
  code: verified
  code_url: https://etherscan.io/address/0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46#code
  proxy_of: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  copies: 28
  family: f5c88c5b5621008dce5a8e479aa13e1a
  upgradeable: 'yes'
  admin: '0xe647951b8e67247643abd45b5acb80096f561624'
value:
  usd: 5870
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xa8b607aa09b6a2e306f93e74c282fb13f6a80452'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  says: this proxy runs the VPool implementation the card reads
  for:
  - notes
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
- id: permit-body
  source: '0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  file: contracts/pool/PoolERC20Permit.sol
  line: 41
  has: permit
  says: permit is defined here
  for:
  - evidence-1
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
- id: supply
  call: '0xa8b607aa09b6a2e306f93e74c282fb13f6a80452'
  fn: totalSupply()(uint256)
  is: '371233913051812408208767'
  says: the token has a supply at this address at the block
  for:
  - what
- id: symbol
  call: '0xa8b607aa09b6a2e306f93e74c282fb13f6a80452'
  fn: symbol()(string)
  is: vaUSDC
  says: the token's symbol is vaUSDC
  for:
  - what
- id: supply-earlier
  call: '0xa8b607aa09b6a2e306f93e74c282fb13f6a80452'
  fn: totalSupply()(uint256)
  is: '1982616834308009256671436'
  at: 20000000
  says: the supply was larger at block 20,000,000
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (PoolERC20Permit.sol:56-57), no ERC-1271 selector in the code; direct approve (PoolERC20.sol:101) remains, matching PQ-19."
  claims: "f25c44a6ac34367552856798e0f40c6c2d5e3032706bc8b75f38229d002db765"
related: []
---

## What happens

The vaUSDC pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x3ceddef5cbe54674fcbe1b4368a68b8d6a20fc46#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

This address is an EIP-1967 proxy to the VPool implementation 0x3cedde... (same implementation as the parent card's vUSDT proxy) but is its own token: vaUSDC, own supply. permit (PoolERC20Permit.sol line 41) recovers the signer on line 56 and requires it to equal owner on line 57 before _approve. approve (PoolERC20.sol line 101) sets the caller's own allowance. Neither isValidSignature selector is in the implementation, so holders with real code are never asked. Under EIP-8151 the recovery returns nothing for such an account.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the implementation, and permit has no such branch (lines 41-61).
- Ruled out: an unused copy: totalSupply() is nonzero at this address at the block and was larger at block 20,000,000, so it has been in use; the card does not say who holds the tokens.
- Ruled out: a different product from the parent: the parent is vUSDT at another address; this one is vaUSDC with its own supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
