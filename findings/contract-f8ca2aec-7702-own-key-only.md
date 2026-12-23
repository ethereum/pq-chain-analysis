---
id: contract-f8ca2aec-7702-own-key-only
format: 2
title: 7702 account's ERC-1271 check takes its own key; real code would end it
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key holder moves this account to real code; the delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8ca2aec44dded39ce822654095d5f7ad3b9e79d'
  code: bytecode
  code_url: https://etherscan.io/address/0xf8ca2aec44dded39ce822654095d5f7ad3b9e79d#code
  copies: 1
  admin: '0xf8ca2aec44dded39ce822654095d5f7ad3b9e79d'
value:
  usd: 47
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before putting real code on this
  account.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xf8ca2aec44dded39ce822654095d5f7ad3b9e79d'
  is: delegation
  target: '0x1d86b3bf056e6dcc13b3e3828da39611e0a3ac0d'
  says: the account's code is an EIP-7702 delegation to the delegate
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf8ca2aec44dded39ce822654095d5f7ad3b9e79d'
  is: '19395666771181627'
  says: the account holds about 0.0194 ETH
  for:
  - what
- id: own
  call: '0x14fdcea3492705b76e85461798a401bbb2b33c48'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x3e964e12db0ffabdc7dd5398990707f0994f45ec49f0cc198e833b0abf0d484814e9a18472f118cdc468c47d00272ade4417f82a742a6de3cc9d6d0c0d77ac911b'
  is: '0x1626ba7e'
  says: a test account running this delegate accepts a signature by its own key
  override:
    '0x14fdcea3492705b76e85461798a401bbb2b33c48':
      code: '0xef01001d86b3bf056e6dcc13b3e3828da39611e0a3ac0d'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: other
  call: '0x14fdcea3492705b76e85461798a401bbb2b33c48'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x991fe07e6ef844e5bab128bd7f41ed6588bf4b93b1ba3e5c625672b9bab944e54100cd82be1f2d1607cef94f34b2b455f5c0e10900bb31d1342038cc845398e41b'
  is: '0xffffffff'
  says: the same account refuses a signature by another key
  override:
    '0x14fdcea3492705b76e85461798a401bbb2b33c48':
      code: '0xef01001d86b3bf056e6dcc13b3e3828da39611e0a3ac0d'
  for:
  - evidence-2
  - justification
  - what
- id: real
  call: '0xf8ca2aec44dded39ce822654095d5f7ad3b9e79d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x3e964e12db0ffabdc7dd5398990707f0994f45ec49f0cc198e833b0abf0d484814e9a18472f118cdc468c47d00272ade4417f82a742a6de3cc9d6d0c0d77ac911b'
  is: '0xffffffff'
  says: this account refuses a signature by a key that is not its own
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
- who: r-f8ca2aec, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: funds-locked is not backed by any check; no 2,300-gas-only exit shown, so impact should
    be left empty or backed (the card was edited after this answer)'
- who: reader-43, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: an EIP-7702 account delegating to unverified code whose isValidSignature
    accepts only the account''s own key (differential call checks with a throwaway key); impact left empty after
    the refuter found no check for funds-locked; a candidate.'
- who: "reader-43"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks deleg, own, other and real pass at block 26438999: the 7702 delegate returns 0x1626ba7e for the account's own key and 0xffffffff for another key; bal reads 0.0194 ETH."
  claims: "eb4deaa655cce8c439d5b07693ad9b8cb4b21839e5a1d2bde0eb9bc7177fa39d"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (5 ok); the only change is impact: value.usd is $47 (a header fact from the dossier, not re-read), so the lead's #3785 ruling makes it funds-locked. The open question on the unverified delegate's other functions stays open and does not bear on impact."
  claims: "eb21f8a1645b1dbf3bb5c26cadbe21ca83f41c95a6124691937f52e23d707e44"
related: []
---

## What happens

This account runs another contract's code through an EIP-7702 delegation and holds 0.019 ETH. In a test, that unverified code accepts an ERC-1271 signature by the account's own key, not another key's. With real code on the account, its own signature stops counting; a delegation keeps working.

## Evidence

- [Account code](https://etherscan.io/address/0xf8ca2aec44dded39ce822654095d5f7ad3b9e79d#code) is an EIP-7702 delegation to the contract at 0x1d86b3bf056e6dcc13b3e3828da39611e0a3ac0d.
- [Delegate code](https://etherscan.io/address/0x1d86b3bf056e6dcc13b3e3828da39611e0a3ac0d#code) answers isValidSignature true only to the signing account in a test.

## Reviewer notes

### Mechanism

Differential eth_call at block 26,438,999: with a throwaway address's code replaced by this account's delegation designator, isValidSignature(bytes32,bytes) returns the ERC-1271 magic value for a signature by that address's key and 0xffffffff for a signature by another throwaway key; the same signature by the first key sent to this account returns 0xffffffff. So the comparison is with the account's own address. EIP-8151's rule (ecrecover returns nothing for an account with real code) is the study's premise, not tested here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The delegate has other functions (operator and settlement lists set only by the account itself, and a setup hook gated by those lists); not analysed as another signature path.
- Ruled out: Token holdings were not read; only ETH is stated.
- Ruled out: Impact is left empty: no read shows how the account's ETH or tokens leave it.

### Questions

- The delegate's source is not verified; its other functions were not analysed, so whether they give another way to approve is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to funds-locked (was not set): holds $47 by value.usd; the lead's ruling on #3785 (#3895).
