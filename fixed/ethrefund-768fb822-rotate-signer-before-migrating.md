---
id: ethrefund-768fb822-rotate-signer-before-migrating
format: 2
title: 'ETHRefund: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'RequestRefund is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x768fb82224b29b0aae912e34a6474005cc152c94'
  name: ETHRefund
  code: verified
  code_url: https://etherscan.io/address/0x768fb82224b29b0aae912e34a6474005cc152c94#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSecret before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x768fb82224b29b0aae912e34a6474005cc152c94'
  file: contracts/ETHRefund.sol
  line: 129
  has: signer = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x768fb82224b29b0aae912e34a6474005cc152c94'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x768fb82224b29b0aae912e34a6474005cc152c94'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x768fb82224b29b0aae912e34a6474005cc152c94'
  file: contracts/ETHRefund.sol
  line: 131
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x768fb82224b29b0aae912e34a6474005cc152c94'
  file: contracts/ETHRefund.sol
  line: 89
  has: function setSecret
  says: setSecret changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x768fb82224b29b0aae912e34a6474005cc152c94'
  fn: secret()(address)
  is: '0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f'
  says: The signer it keeps in storage is 0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x768fb82224b29b0aae912e34a6474005cc152c94'
  file: 'ETHRefund.sol'
  line: 48
  has: 'require(isRefundActive, "requestRefund: Refund is not active");'
  says: 'requestRefund reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x768fb82224b29b0aae912e34a6474005cc152c94'
  fn: 'isRefundActive()(bool)'
  is: false
  says: 'isRefundActive at the block: requestRefund is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x768fb82224b29b0aae912e34a6474005cc152c94'
  file: 'ETHRefund.sol'
  lines: [96, 97]
  has: 'function setRefundStatus(bool status) external onlyOwner { isRefundActive = status;'
  says: 'the owner can turn it on with setRefundStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x768fb82224b29b0aae912e34a6474005cc152c94'
  fn: 'owner()(address)'
  is: '0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 129 and 131 compare the ecrecover result with the stored secret, there is no 1271 path, the owner can call setSecret (line 89), and the signer 0xc803\u2026610f has no code."
  claims: "730271e35d33894975d93b42764968ef10044babf1dc529e19e3dd8d54372209"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requestRefund is shut at the block (isRefundActive() read; ETHRefund.sol:48); the owner can reopen it with setRefundStatus (line 96); recovery against the signer, no 1271 selector."
  claims: "0c10e4577fdbdb918845f9b44a69de1aff31e41260414fb1dc44ce27c1ed6230"
related: []
---

## What happens

ETHRefund's requestRefund checks the stored signer's ECDSA signature, and at the block requestRefund is shut: isRefundActive is off. The owner can turn it on; then a signer that takes real code breaks requestRefund. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyHashSignature](https://etherscan.io/address/0x768fb82224b29b0aae912e34a6474005cc152c94#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSecret and setRefundStatus](https://etherscan.io/address/0x768fb82224b29b0aae912e34a6474005cc152c94#code) change the signer and reopen requestRefund, which is shut at the block.
- The signer at the block is [0xc803…610f](https://etherscan.io/address/0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f), an account without code.

## Reviewer notes

### Mechanism

_verifyHashSignature (contracts/ETHRefund.sol, line 100) recovers a signer on line 129 and tests it on line 131 against the signer it keeps in storage (secret() returns 0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f). Neither isValidSignature selector is in the code, so that account is never asked. setSecret (contracts/ETHRefund.sol, line 89) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isRefundActive() is false at the block, so requestRefund reverts (line 48). The owner, an account without code that has sent transactions, can turn it on with setRefundStatus (line 96); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
