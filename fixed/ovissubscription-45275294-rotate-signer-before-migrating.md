---
id: ovissubscription-45275294-rotate-signer-before-migrating
format: 2
title: 'OvisSubscription: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45275294cb7e784b89c52daad5039e3148bdca4c'
  name: OvisSubscription
  code: verified
  code_url: https://etherscan.io/address/0x45275294cb7e784b89c52daad5039e3148bdca4c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x473f9ca55c38c903ab3e732ff9d8cc318c919d00'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x45275294cb7e784b89c52daad5039e3148bdca4c'
  file: contracts/OvisSubs.sol
  line: 66
  has: signerAddress == _messageHash.toEthSignedMessageHash().recover(signature),
  says: subscribe recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x45275294cb7e784b89c52daad5039e3148bdca4c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x45275294cb7e784b89c52daad5039e3148bdca4c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x45275294cb7e784b89c52daad5039e3148bdca4c'
  file: contracts/OvisSubs.sol
  line: 55
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x45275294cb7e784b89c52daad5039e3148bdca4c'
  fn: signerAddress()(address)
  is: '0xf94aa8033120bac1b87e6409fc03a119727bf085'
  says: The signer it keeps in storage is 0xf94aa8033120bac1b87e6409fc03a119727bf085 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf94aa8033120bac1b87e6409fc03a119727bf085'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: At OvisSubs.sol:66, subscribe compares the ECDSA-recovered address with the stored signerAddress. The owner can change it with updateSignerAddress (line 55), and the signer 0xf94a\u2026f085 has no code."
  claims: "6ba31ee98c1c0b039c06a0049f77041e826e67f35ddaab54ca28fe75069e8b90"
related: []
---

## What happens

OvisSubscription accepts a call to subscribe only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSignerAddress changes the signer.

## Evidence

- [subscribe](https://etherscan.io/address/0x45275294cb7e784b89c52daad5039e3148bdca4c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerAddress](https://etherscan.io/address/0x45275294cb7e784b89c52daad5039e3148bdca4c#code) changes the signer; only the owner can call it.
- The signer at the block is [0xf94a…f085](https://etherscan.io/address/0xf94aa8033120bac1b87e6409fc03a119727bf085), an account without code.

## Reviewer notes

### Mechanism

subscribe (contracts/OvisSubs.sol, line 60) recovers a signer on line 66 and tests it on line 66 against the signer it keeps in storage (signerAddress() returns 0xf94aa8033120bac1b87e6409fc03a119727bf085). Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/OvisSubs.sol, line 55) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
