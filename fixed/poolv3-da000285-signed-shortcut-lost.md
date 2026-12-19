---
id: poolv3-da000285-signed-shortcut-lost
format: 2
title: Trade WETH v3 holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda0002859b2d05f66a753d8241fcde8623f26f4f'
  name: PoolV3
  code: verified
  code_url: https://etherscan.io/address/0xda0002859b2d05f66a753d8241fcde8623f26f4f#code
  copies: 10
  family: f7c36a9c8160e913f0f3a0a37a635be2
  upgradeable: 'no'
value:
  usd: 956086
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xda0002859b2d05f66a753d8241fcde8623f26f4f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xda0002859b2d05f66a753d8241fcde8623f26f4f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xda0002859b2d05f66a753d8241fcde8623f26f4f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xda0002859b2d05f66a753d8241fcde8623f26f4f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xda0002859b2d05f66a753d8241fcde8623f26f4f'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xda0002859b2d05f66a753d8241fcde8623f26f4f'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xda0002859b2d05f66a753d8241fcde8623f26f4f'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  line: 136
  has: approve
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: supply
  call: '0xda0002859b2d05f66a753d8241fcde8623f26f4f'
  fn: totalSupply()(uint256)
  is: 486004492791720778821
  says: the token has a supply at this address
  for:
  - what
- id: supply-early
  call: '0xda0002859b2d05f66a753d8241fcde8623f26f4f'
  fn: totalSupply()(uint256)
  at: 26000000
  is: 610303777799721304822
  says: the supply was different at an earlier block
  for:
  - what
- id: symbol
  call: '0xda0002859b2d05f66a753d8241fcde8623f26f4f'
  fn: symbol()(string)
  is: dWETHV3
  says: the token's symbol is dWETHV3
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (ERC20Permit.sol:64-65), no ERC-1271; direct approve (ERC20.sol:136) remains; supply changed, so in use."
  claims: "55142cf88cc0c114b3f523e7865f154d73dc04f6dd2e93c7ba15e7dc474e2126"
related: []
---

## What happens

The dWETHV3 pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply moved between blocks, so it is in use.

## Evidence

- [permit](https://etherscan.io/address/0xda0002859b2d05f66a753d8241fcde8623f26f4f#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xda0002859b2d05f66a753d8241fcde8623f26f4f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 49-66) builds its digest and recovers the signer on line 64; the recovered address must equal the holder (line 65) before the allowance is set. approve (ERC20.sol, line 136) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the bytecode and permit has no such branch (lines 49-66).
- Ruled out: an unused copy: totalSupply() changed between blocks 26,000,000 and 26,438,999 at this address.
- Ruled out: same state as the parent card's token: this address's name is Trade WETH v3 and its supply differs from the parent's; only the code's permit is shared.

### Questions

- whose money the pool holds is not shown by any check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
