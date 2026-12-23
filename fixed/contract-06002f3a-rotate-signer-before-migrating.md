---
id: contract-06002f3a-rotate-signer-before-migrating
format: 2
title: Withdrawal signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed withdrawals stop counting for a signer whose account takes real code; an operator can replace
  the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06002f3a51346d5f30bd20706a06fb7186cdf310'
  code: bytecode
  code_url: https://etherscan.io/address/0x06002f3a51346d5f30bd20706a06fb7186cdf310#code
  proxy_of: '0xfccb32d8c4930e1008776a7beb3a08f74c174482'
  copies: 2
  family: 58df1af6cbd7b722e5eb2e3f3ca9cc85
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Replace any withdrawal signer with addSigner and removeSigner before moving that signer's account to real
  code.
evidence_level: bytecode
checks:
- id: typehash
  bytecode: '0xfccb32d8c4930e1008776a7beb3a08f74c174482'
  has: 97d6794fe8bc5a3cc239423b8b5fb4b9a8f3de3c9f73ee28c4a756f2865f900d
  says: the code builds a signed withdrawal claim with this typehash and recovers its signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x06002f3a51346d5f30bd20706a06fb7186cdf310'
  fn: withdrawSigners(address)(bool)
  args:
  - '0x3a54ff0aa0bf61da1401814202cf3b5127c63232'
  is: true
  says: an address with no code is on the stored signer list
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xfccb32d8c4930e1008776a7beb3a08f74c174482'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: operator
  call: '0x06002f3a51346d5f30bd20706a06fb7186cdf310'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xc1676a4163cd6e58502eb5567b3ae56a40154546'
  is: true
  says: an operator account holds the role that manages the signer list
  for:
  - action
  - justification
  - what
- id: add
  selector: '0xfccb32d8c4930e1008776a7beb3a08f74c174482'
  fn: addSigner(address)
  says: the code has the addSigner function
  for:
  - action
  - justification
  - what
- id: gate
  call: '0x06002f3a51346d5f30bd20706a06fb7186cdf310'
  fn: addSigner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: addSigner reverts for an account without the operator role
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06002f3a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: 'agree: card does not say whose money is paid out; the address holds about 0.02 USD, so low stakes'
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Withdrawal signer list checked with ECDSA only; an operator replaces signers (unverified code,
    candidate). PQ-17 INFORMATIONAL, was LOW. Refuter agreed (it noted whose money is not stated; the card claims
    no holdings), reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Typehash present, no 1271 selector, withdrawSigners(signer) true, operator holds role and addSigner reverts for others; fits PQ-17 INFORMATIONAL."
  claims: "ae3f1264630237184a117fe98c0bb7893d7deb1f86424460da754466433fa702"
related: []
---

## What happens

This contract pays out signed withdrawal claims when the signature recovers to an address on its stored signer list. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. An operator can replace signers.

## Evidence

- [Code](https://etherscan.io/address/0xfccb32d8c4930e1008776a7beb3a08f74c174482#code) holds the signed-claim typehash and no ERC-1271 selector.

## Reviewer notes

### Mechanism

The implementation (unverified, read from bytecode and a decompiler) has a function (selector 0xa74c3483 as dispatched) that checks a deadline, an unused claim nonce, builds an EIP-712 hash with typehash 0x97d6794f... (WITHDRAW_CLAIM_TYPEHASH), recovers the signer with the OpenZeppelin ECDSA tryRecover, and requires withdrawSigners[recovered] (storage slot 7) else reverts. Only that mapping is consulted; there is no isValidSignature call. addSigner (0xeb12d61e) and removeSigner (0x0e316ab7) set that mapping and require OPERATOR_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the implementation has no 0x1626ba7e selector and no staticcall other than the recovery and UUPS proxiableUUID.
- Ruled out: which other signers exist: not read; only the signer found in logs near deployment is checked.
- Ruled out: funds held: not claimed; an EMERGENCY_ROLE emergencyWithdraw exists, balances are not part of this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
