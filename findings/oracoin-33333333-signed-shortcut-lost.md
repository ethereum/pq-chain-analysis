---
id: oracoin-33333333-signed-shortcut-lost
format: 2
title: ORA holders whose accounts take real code lose permit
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
  address: '0x33333333fede34409fb7f67c6585047e1f653333'
  name: ORACoin
  code: verified
  code_url: https://etherscan.io/address/0x33333333fede34409fb7f67c6585047e1f653333#code
  copies: 2
  family: e6a14df112d9453f561eb3d297594572
  upgradeable: 'no'
value:
  usd: 199894
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x33333333fede34409fb7f67c6585047e1f653333'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x33333333fede34409fb7f67c6585047e1f653333'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x33333333fede34409fb7f67c6585047e1f653333'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x33333333fede34409fb7f67c6585047e1f653333'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x33333333fede34409fb7f67c6585047e1f653333'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 44
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x33333333fede34409fb7f67c6585047e1f653333'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x33333333fede34409fb7f67c6585047e1f653333'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x33333333fede34409fb7f67c6585047e1f653333'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 127
  has: approve
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: supply
  call: '0x33333333fede34409fb7f67c6585047e1f653333'
  fn: totalSupply()(uint256)
  is: '333333333000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x33333333fede34409fb7f67c6585047e1f653333'
  fn: symbol()(string)
  is: ORA
  says: the token's symbol is ORA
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
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.sol:61-62 recovers with ECDSA and requires signer==owner, no 1271 selector in source or code; approve (ERC20.sol:127) stays direct."
  claims: "8a3b570dd5dc43e78ab08ad77b3ba208fcc1c00723492200d2401a076b5e020b"
related: []
---

## What happens

The ORA token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x33333333fede34409fb7f67c6585047e1f653333#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x33333333fede34409fb7f67c6585047e1f653333#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit.sol, line 44) recovers the signer with ECDSA on line 61 and requires it to equal the holder on line 62 before setting the allowance. approve (ERC20.sol, line 127) sets the caller's own allowance. Neither isValidSignature selector is in the deployed code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither selector is in the deployed code and permit has no such branch.
- Ruled out: an unused copy: totalSupply() is read at this address at the block; the parent card's address (TestCoin) is a different deployment with its own name and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
