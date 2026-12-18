---
id: dbncoordinator-8922a712-rotate-signer-before-migrating
format: 2
title: 'DBNCoordinator: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8922a71214baca269ac7cdb455e8570fb75235ca'
  name: DBNCoordinator
  code: verified
  code_url: https://etherscan.io/address/0x8922a71214baca269ac7cdb455e8570fb75235ca#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd48db54eafd7d529865aca71419506ec5fbed4ab'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8922a71214baca269ac7cdb455e8570fb75235ca'
  file: contracts/OwnerSignedTicketRestrictable.sol
  line: 62
  has: address addr = ECDSA.recover(
  says: checkTicket recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8922a71214baca269ac7cdb455e8570fb75235ca'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8922a71214baca269ac7cdb455e8570fb75235ca'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8922a71214baca269ac7cdb455e8570fb75235ca'
  file: contracts/OwnerSignedTicketRestrictable.sol
  line: 67
  has: require(addr == owner(), "BAD_SIGNATURE");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x8922a71214baca269ac7cdb455e8570fb75235ca'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8922a71214baca269ac7cdb455e8570fb75235ca'
  fn: owner()(address)
  is: '0xd48db54eafd7d529865aca71419506ec5fbed4ab'
  says: Its owner is 0xd48db54eafd7d529865aca71419506ec5fbed4ab at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd48db54eafd7d529865aca71419506ec5fbed4ab'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkTicket recovers via ECDSA and requires owner() (OwnerSignedTicketRestrictable.sol:62,67), no 1271 selector, transferOwnership present, owner 0xd48d\u2026d4ab has no code."
  claims: "5dba9fbe0bf39542a4b02bfd78a07f49752614b2eca21d636373249ccf342a23"
related: []
---

## What happens

DBNCoordinator checks an ECDSA signature in checkTicket and accepts only its owner. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. transferOwnership changes the signer.

## Evidence

- [checkTicket](https://etherscan.io/address/0x8922a71214baca269ac7cdb455e8570fb75235ca#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0x8922a71214baca269ac7cdb455e8570fb75235ca#code) changes the signer; only the owner can call it.
- The signer at the block is [0xd48d…d4ab](https://etherscan.io/address/0xd48db54eafd7d529865aca71419506ec5fbed4ab), an account without code.

## Reviewer notes

### Mechanism

checkTicket (contracts/OwnerSignedTicketRestrictable.sol, line 50) recovers a signer on line 62 and tests it on line 67 against its owner (owner() returns 0xd48db54eafd7d529865aca71419506ec5fbed4ab). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
