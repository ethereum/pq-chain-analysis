---
id: alphahallowz-c3a8d1fa-rotate-signer-before-migrating
format: 2
title: 'AlphaHallowz: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed claims are sold out. If the admin raises the cap, claim signatures from a signer with real code fail.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3a8d1fa3ff6f5b9394d265951416285a366841e'
  name: AlphaHallowz
  code: verified
  code_url: https://etherscan.io/address/0xc3a8d1fa3ff6f5b9394d265951416285a366841e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xc3a8d1fa3ff6f5b9394d265951416285a366841e'
  file: contracts/AlphaHallowz.sol
  line: 192
  has: address signer = ECDSA.recover(message, signature);
  says: _validateClaim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc3a8d1fa3ff6f5b9394d265951416285a366841e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc3a8d1fa3ff6f5b9394d265951416285a366841e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc3a8d1fa3ff6f5b9394d265951416285a366841e'
  file: contracts/AlphaHallowz.sol
  line: 193
  has: return hasRole(SIGNER_ROLE, signer);
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xc3a8d1fa3ff6f5b9394d265951416285a366841e'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x98cb0466d9fa05e13ee052cc101ef63ae7aa90b0'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: claim-cap
  source: '0xc3a8d1fa3ff6f5b9394d265951416285a366841e'
  file: contracts/AlphaHallowz.sol
  lines: [86, 95]
  has: totalSupply() + amount > collectionSize
  says: A signed claim must fit under the collection cap
  for: [what, evidence-1, justification, notes]
- id: minted
  call: '0xc3a8d1fa3ff6f5b9394d265951416285a366841e'
  fn: totalSupply()(uint256)
  is: 5500
  says: Supply is 5,500
  for: [what, evidence-1, justification, notes]
- id: cap
  call: '0xc3a8d1fa3ff6f5b9394d265951416285a366841e'
  fn: collectionSize()(uint256)
  is: 5500
  says: The collection cap is 5,500
  for: [what, evidence-1, justification, notes]
- id: cap-setter
  source: '0xc3a8d1fa3ff6f5b9394d265951416285a366841e'
  file: contracts/AlphaHallowz.sol
  lines: [125, 127]
  has: collectionSize = _collectionSize;
  says: The default admin can raise the cap
  for: [what, evidence-2, justification, notes]
- id: cap-admin
  call: '0xc3a8d1fa3ff6f5b9394d265951416285a366841e'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0xa998ef3143df1abccf48acf4f62175e6ba330901']
  is: true
  says: This account holds the default admin role
  for: [what, evidence-2, notes]
- id: cap-admin-code
  code: '0xa998ef3143df1abccf48acf4f62175e6ba330901'
  is: empty
  says: The default admin is an account without code
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 5,500 claim slots are filled; the verified cap setter is controlled by a live default administrator."
  claims: "d6ca3bf16e6cb359f50f9f68f64cc9a30276d536891fea1e299d5031e7f0dc58"
related: []
---

## What happens

AlphaHallowz's signed claims are sold out. The admin can raise the cap. If claims reopen, a signer that takes real code cannot authorize them. The admin can grant the signing role to another key first, and EIP-7702 delegations still work.

## Evidence

- [Claim](https://etherscan.io/address/0xc3a8d1fa3ff6f5b9394d265951416285a366841e#code) checks an ECDSA signature and the exhausted 5,500-token collection cap.
- The admin can [raise the cap and grant the signing role](https://etherscan.io/address/0xc3a8d1fa3ff6f5b9394d265951416285a366841e#code).
- The address recovered in its latest signature check on record is [0x98cb…90b0](https://etherscan.io/address/0x98cb0466d9fa05e13ee052cc101ef63ae7aa90b0), an account without code.

## Reviewer notes

### Mechanism

_validateClaim (contracts/AlphaHallowz.sol, line 188) recovers a signer on line 192 and tests it on line 193 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- No positive signed claim fits under the cap at line 88: supply and cap are both 5,500. An account without code holds the default admin role and can raise the cap (125–127). Unsigned mint spends Soulz; it does not redeem a signed claim.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: recorded the sold-out signed claims and the admin's ability to raise the cap.
