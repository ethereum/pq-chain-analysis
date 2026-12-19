---
id: promotion-be3ce2ca-rotate-signer-before-migrating
format: 2
title: 'Promotion: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe3ce2ca155b83a84049ac870685ead2a57521d5'
  name: Promotion
  code: verified
  code_url: https://etherscan.io/address/0xbe3ce2ca155b83a84049ac870685ead2a57521d5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbca325de0d55c3f93eba733456795771fb874a8f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbe3ce2ca155b83a84049ac870685ead2a57521d5'
  file: contracts/Promotion.sol
  line: 24
  has: require(signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(keccak256(abi.encodePacked(block.chainid, _msgSen
  says: promote recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbe3ce2ca155b83a84049ac870685ead2a57521d5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbe3ce2ca155b83a84049ac870685ead2a57521d5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbe3ce2ca155b83a84049ac870685ead2a57521d5'
  file: contracts/Promotion.sol
  line: 37
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbe3ce2ca155b83a84049ac870685ead2a57521d5'
  fn: signer()(address)
  is: '0x42671d9b60651bde6bd85b2c0c959045001a6c00'
  says: The signer it keeps in storage is 0x42671d9b60651bde6bd85b2c0c959045001a6c00 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x42671d9b60651bde6bd85b2c0c959045001a6c00'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: promote (Promotion.sol:24) checks an ECDSA recovery against the stored signer and has no 1271 path. The owner-only setSigner (line 37) replaces it, and the signer 0x4267\u20266c00 has no code."
  claims: "f0cce91ca301b7834b812f3263e1500271e685610c1dff8b134828ffccb72e5f"
related: []
---

## What happens

Promotion accepts a call to promote only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [promote](https://etherscan.io/address/0xbe3ce2ca155b83a84049ac870685ead2a57521d5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xbe3ce2ca155b83a84049ac870685ead2a57521d5#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4267…6c00](https://etherscan.io/address/0x42671d9b60651bde6bd85b2c0c959045001a6c00), an account without code.

## Reviewer notes

### Mechanism

promote (contracts/Promotion.sol, line 23) recovers a signer on line 24 and tests it on line 24 against the signer it keeps in storage (signer() returns 0x42671d9b60651bde6bd85b2c0c959045001a6c00). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Promotion.sol, line 37) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
