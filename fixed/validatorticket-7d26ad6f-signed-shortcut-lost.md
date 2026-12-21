---
id: validatorticket-7d26ad6f-signed-shortcut-lost
format: 2
title: Puffer Validator Ticket holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d26ad6f6ba9d6ba1de0218ae5e20cd3a273a55a'
  name: ValidatorTicket
  code: verified
  code_url: https://etherscan.io/address/0x44aad4a428661d15c3a983d2a8cbbdf62e6308ed#code
  proxy_of: '0x44aad4a428661d15c3a983d2a8cbbdf62e6308ed'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x44aad4a428661d15c3a983d2a8cbbdf62e6308ed'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x44aad4a428661d15c3a983d2a8cbbdf62e6308ed'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x7d26ad6f6ba9d6ba1de0218ae5e20cd3a273a55a'
  fn: totalSupply()(uint256)
  is: '324197506550368232746685'
  says: the token has a supply at the block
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
- who: r-7d26ad6f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; the live proxy of a removed bare implementation.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:63-67) uses ECDSA.recover and requires signer == owner, no ERC-1271; ValidatorTicket does not override permit or approve; supply is live"
  claims: "122375215d5f6358f8c3a1016b36d8557e5a111c878844673d0ad90fda4e6692"
related: []
---

## What happens

Puffer Validator Ticket is a live token whose permit recovers the holder with ECDSA only. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. Direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x44aad4a428661d15c3a983d2a8cbbdf62e6308ed#code) recovers the signer with ECDSA.recover and requires it to equal the owner.

## Reviewer notes

### Mechanism

The proxy runs ValidatorTicket (implementation 0x44aa...), which inherits OpenZeppelin ERC20PermitUpgradeable (no permit override in ValidatorTicket). permit (lines 49-71) calls ECDSA.recover and requires the result to equal owner; there is no ERC-1271 path. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts; approve is the direct route.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit uses ECDSA.recover only, no SignatureChecker (lines 49-71).
- Ruled out: the address is a live proxy with supply, not a bare implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
