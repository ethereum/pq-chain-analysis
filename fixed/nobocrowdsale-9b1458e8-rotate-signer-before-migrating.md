---
id: nobocrowdsale-9b1458e8-rotate-signer-before-migrating
format: 2
title: 'NoboCrowdsale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The crowdsale has not started. If the owner starts it, a signer with real code breaks sales; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b1458e81303e09964e9188333901eb9dd4d9f9f'
  name: NoboCrowdsale
  code: verified
  code_url: https://etherscan.io/address/0x9b1458e81303e09964e9188333901eb9dd4d9f9f#code
  copies: 1
  admin: '0xa4d626db3eb7c1739d8d3ce40ea6d88d981d7f53'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9b1458e81303e09964e9188333901eb9dd4d9f9f'
  file: NoboCrowdsale.sol
  line: 425
  has: signer == ecrecover(
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9b1458e81303e09964e9188333901eb9dd4d9f9f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9b1458e81303e09964e9188333901eb9dd4d9f9f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9b1458e81303e09964e9188333901eb9dd4d9f9f'
  file: NoboCrowdsale.sol
  line: 877
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9b1458e81303e09964e9188333901eb9dd4d9f9f'
  fn: signer()(address)
  is: '0x5d23603eed3ae75e96189303547a7d8446c33de6'
  says: The signer it keeps in storage is 0x5d23603eed3ae75e96189303547a7d8446c33de6 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5d23603eed3ae75e96189303547a7d8446c33de6'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: started-condition
  source: '0x9b1458e81303e09964e9188333901eb9dd4d9f9f'
  file: NoboCrowdsale.sol
  line: 659
  has: onlyDuring(Status.started)
  says: purchaseTokens runs only while the status is started
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: status-unstarted
  call: '0x9b1458e81303e09964e9188333901eb9dd4d9f9f'
  fn: status()(uint8)
  is: '0'
  says: The status is 0 (unstarted) at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: start-setter
  source: '0x9b1458e81303e09964e9188333901eb9dd4d9f9f'
  file: NoboCrowdsale.sol
  lines:
  - 738
  - 745
  has: status = Status.started;
  says: startCrowdsale (owner, while access is allowed and the sale is unstarted) sets the status to started
  for:
  - what
  - evidence-2
  - notes
- id: access-allowed
  call: '0x9b1458e81303e09964e9188333901eb9dd4d9f9f'
  fn: accessAllowed()(bool)
  is: 'true'
  says: Access is allowed at the block, so the owner can call startCrowdsale
  for:
  - what
  - notes
- id: owner
  call: '0x9b1458e81303e09964e9188333901eb9dd4d9f9f'
  fn: owner()(address)
  is: '0xa4d626db3eb7c1739d8d3ce40ea6d88d981d7f53'
  says: The owner can start the crowdsale
  for:
  - what
  - evidence-3
  - notes
- id: owner-code
  code: '0xa4d626db3eb7c1739d8d3ce40ea6d88d981d7f53'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xa4d626db3eb7c1739d8d3ce40ea6d88d981d7f53'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isValidAccessMessage (line 425) checks ecrecover against stored signer 0x5d23\u20263de6 (no code), with no 1271 path; changeSigner (line 877) replaces it, and the supervisor is a live key."
  claims: "5cb2cbda5bf58752c202d54cc304165d85323a0e14fb919387150877a8f2fe79"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidAccessMessage (NoboCrowdsale.sol:425) is the only recover; status unstarted, accessAllowed true, EOA owner can start; supervisor (slot 2) is an EOA, nonce 34"
  claims: "e9fafef85c4912e0a6a98f9385ad1e79f8cc11c5bcc448c27f03374eedf291ed"
related: []
---

## What happens

NoboCrowdsale's signed sale, purchaseTokens, is dormant: the crowdsale has not started. The owner can start it; then each purchase needs the stored signer's ECDSA signature and fails if that signer takes real code. EIP-7702 delegations still work. The signer can be replaced while the sale is paused.

## Evidence

- [purchaseTokens](https://etherscan.io/address/0x9b1458e81303e09964e9188333901eb9dd4d9f9f#code) runs only while the crowdsale is started, then checks an ECDSA signature against the stored signer.
- [startCrowdsale and changeSigner](https://etherscan.io/address/0x9b1458e81303e09964e9188333901eb9dd4d9f9f#code) start the sale (owner) and replace the signer while it is paused (supervisor).
- The crowdsale has not started; the owner is [0xa4d6…7f53](https://etherscan.io/address/0xa4d626db3eb7c1739d8d3ce40ea6d88d981d7f53), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (NoboCrowdsale.sol, line 405) recovers a signer on line 425 and tests it on line 425 against the signer it keeps in storage (signer() returns 0x5d23603eed3ae75e96189303547a7d8446c33de6). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (NoboCrowdsale.sol, line 877) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 0 (unstarted) and purchaseTokens (line 659) runs only when started. The owner, an account without code that has sent transactions, can call startCrowdsale (line 738) while accessAllowed is true; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the unstarted crowdsale and the owner's startCrowdsale that reopens it; migration notice and rating stand.
