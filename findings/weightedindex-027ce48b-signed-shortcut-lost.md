---
id: weightedindex-027ce48b-signed-shortcut-lost
format: 2
title: Pea Pod holders whose accounts take real code lose permit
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
  address: '0x027ce48b9b346728557e8d420fe936a72bf9b1c7'
  name: WeightedIndex
  code: verified
  code_url: https://etherscan.io/address/0x027ce48b9b346728557e8d420fe936a72bf9b1c7#code
  copies: 12
  family: da253020d130a43c9e68d9c807408018
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x027ce48b9b346728557e8d420fe936a72bf9b1c7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x027ce48b9b346728557e8d420fe936a72bf9b1c7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x027ce48b9b346728557e8d420fe936a72bf9b1c7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x027ce48b9b346728557e8d420fe936a72bf9b1c7'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0x027ce48b9b346728557e8d420fe936a72bf9b1c7'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 49
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x027ce48b9b346728557e8d420fe936a72bf9b1c7'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x027ce48b9b346728557e8d420fe936a72bf9b1c7'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x027ce48b9b346728557e8d420fe936a72bf9b1c7'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 136
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x027ce48b9b346728557e8d420fe936a72bf9b1c7'
  fn: totalSupply()(uint256)
  is: '643140149950958093242256'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: name
  call: '0x027ce48b9b346728557e8d420fe936a72bf9b1c7'
  fn: name()(string)
  is: Pea Pod
  says: the token's name is Pea Pod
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20Permit.sol:64-65), no ERC-1271 selector in the code, and direct approve (ERC20.sol:136) remains: PQ-19 fits."
  claims: "fdd5bcd266150396a2ae024416ae7f424af901a09227940f005c732a01831114"
related: []
---

## What happens

The Pea Pod token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x027ce48b9b346728557e8d420fe936a72bf9b1c7#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x027ce48b9b346728557e8d420fe936a72bf9b1c7#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, line 49) builds the EIP-712 digest and recovers the signer with ECDSA on line 64; the recovered address must equal the holder (line 65) before the allowance is set. approve (ERC20.sol, line 136) sets the caller's own allowance. Neither isValidSignature selector is in the deployed code. Under EIP-8151 the recovery returns nothing for an account with real code, so permit refuses it; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the deployed code.
- Ruled out: an unused copy: totalSupply() is non-zero at this address, which holds no ETH or priced tokens itself.
- Ruled out: another signed function: the source has no recovery except permit's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
