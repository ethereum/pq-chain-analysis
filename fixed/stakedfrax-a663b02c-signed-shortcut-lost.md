---
id: stakedfrax-a663b02c-signed-shortcut-lost
format: 2
title: sFRAX holders whose accounts take real code lose permit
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
  address: '0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32'
  name: StakedFrax
  code: verified
  code_url: https://etherscan.io/address/0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32#code
  copies: 2
  family: 8f1fc8e57c832952197d5c419b442559
  upgradeable: 'no'
value:
  usd: 64855941
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: match
  source: '0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32'
  fn: totalSupply()(uint256)
  is: 56154306552074598290302599
  says: the token has a supply at the pinned block
  for:
  - what
- id: supply-earlier
  call: '0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32'
  fn: totalSupply()(uint256)
  at: 25438999
  is: 56158455370068814607739461
  says: the supply differs 1,000,000 blocks earlier, so the vault has moved
  for:
  - what
- id: symbol
  call: '0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32'
  fn: symbol()(string)
  is: sFRAX
  says: the token's symbol is sFRAX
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
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20.sol:116) recovers via ecrecover and requires owner match (line 154); no ERC-1271 in source or bytecode; direct approve (line 68) remains; vault supply moved, no duplicate."
  claims: "2a866332fdbeddca9f7edcb72f91b3caa2a264dc46fcfb91e2d1eb542bd767ab"
related: []
---

## What happens

The sFRAX vault token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The vault is in use: its supply moved between earlier blocks and the pinned one.

## Evidence

- [permit](https://etherscan.io/address/0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, line 116) recovers the signer on line 130; it must equal the holder (line 154) before the allowance is set. approve (line 68) sets the caller's allowance directly. Neither isValidSignature selector is in the deployed code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused copy: supply is non-zero and moved between blocks 25,438,999 and 26,438,999 here; this address differs from the parent card's copy, which holds a 1,000-token supply.
- Ruled out: another recovery in src: grep of src finds no ecrecover or isValidSignature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
