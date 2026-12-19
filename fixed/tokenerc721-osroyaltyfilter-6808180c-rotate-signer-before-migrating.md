---
id: tokenerc721-osroyaltyfilter-6808180c-rotate-signer-before-migrating
format: 2
title: 'This contract: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6808180c8fe9085480623daa8468c2af951bd9a7'
  name: TokenERC721_OSRoyaltyFilter
  code: verified
  code_url: https://etherscan.io/address/0x9514933c7477994c539c78171e121fac770c38a0#code
  proxy_of: '0x9514933c7477994c539c78171e121fac770c38a0'
  copies: 2
  family: b789b03fce45b1eae6e7bcda60c2cde8
  admin: '0x33d6c6e2210505009d44de744a5675e087000e3a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x9514933c7477994c539c78171e121fac770c38a0'
  file: contracts/token/TokenERC721_OSRoyaltyFilter.sol
  line: 167
  has: address signer = recoverAddress(_req, _signature);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9514933c7477994c539c78171e121fac770c38a0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9514933c7477994c539c78171e121fac770c38a0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9514933c7477994c539c78171e121fac770c38a0'
  file: contracts/token/TokenERC721_OSRoyaltyFilter.sol
  line: 168
  has: return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x9514933c7477994c539c78171e121fac770c38a0'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (lines 167-168) recovers via ECDSA against MINTER_ROLE with no 1271 selector; grantRole exists and the admin 0x33d6\u2026 holds DEFAULT_ADMIN_ROLE (owner() returns it), a live EOA."
  claims: "04832fbe51c5c54b7e3635ab3aaa29a0430701a26b2f97cb961afd24009264a0"
related: []
---

## What happens

This contract checks an ECDSA signature in verify and accepts only a holder of its signing role. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. grantRole changes who may sign.

## Evidence

- [verify](https://etherscan.io/address/0x9514933c7477994c539c78171e121fac770c38a0#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole](https://etherscan.io/address/0x9514933c7477994c539c78171e121fac770c38a0#code) changes who may sign.

## Reviewer notes

### Mechanism

verify (contracts/token/TokenERC721_OSRoyaltyFilter.sol, line 166) recovers a signer on line 167 and tests it on line 168 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
