---
id: poolv3-da000000-signed-shortcut-lost
format: 2
title: Trade USDC v3 holders whose accounts take real code lose permit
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
  address: '0xda00000035fef4082f78def6a8903bee419fbf8e'
  name: PoolV3
  code: verified
  code_url: https://etherscan.io/address/0xda00000035fef4082f78def6a8903bee419fbf8e#code
  copies: 10
  family: f7c36a9c8160e913f0f3a0a37a635be2
  upgradeable: 'no'
value:
  usd: 493341
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xda00000035fef4082f78def6a8903bee419fbf8e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xda00000035fef4082f78def6a8903bee419fbf8e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xda00000035fef4082f78def6a8903bee419fbf8e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xda00000035fef4082f78def6a8903bee419fbf8e'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xda00000035fef4082f78def6a8903bee419fbf8e'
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
  source: '0xda00000035fef4082f78def6a8903bee419fbf8e'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xda00000035fef4082f78def6a8903bee419fbf8e'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  line: 136
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0xda00000035fef4082f78def6a8903bee419fbf8e'
  fn: totalSupply()(uint256)
  is: 422226251295
  says: supply at the pinned block
  for:
  - what
- id: supply-old
  call: '0xda00000035fef4082f78def6a8903bee419fbf8e'
  fn: totalSupply()(uint256)
  at: 20000000
  is: 66321800439346
  says: supply at block 20,000,000 differs, so the token moves
  for:
  - what
- id: symbol
  call: '0xda00000035fef4082f78def6a8903bee419fbf8e'
  fn: symbol()(string)
  is: dUSDCV3
  says: the token's symbol is dUSDCV3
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer==owner (ERC20Permit.sol:64-65), no ERC-1271 selector in code; direct approve (ERC20.sol:136) remains, matching PQ-19."
  claims: "5f7f1fdbfb8e5c6e790ec3203a55117ddf2000f072efbddf3c30d06633e67007"
related: []
---

## What happens

The dUSDCV3 token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use: its supply moved since 2024.

## Evidence

- [permit](https://etherscan.io/address/0xda00000035fef4082f78def6a8903bee419fbf8e#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xda00000035fef4082f78def6a8903bee419fbf8e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, line 49) recovers the signer on line 64 and requires it to equal the holder (line 65) before setting the allowance. approve (ERC20.sol, line 136) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() differs at block 20,000,000 and at the pinned block, so it has moved.
- Ruled out: this is a different token from the parent card's (dDOLAV3); same code, own name, symbol and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
