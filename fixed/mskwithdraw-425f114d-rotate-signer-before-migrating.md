---
id: mskwithdraw-425f114d-rotate-signer-before-migrating
format: 2
title: 'MSKWithdraw: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x425f114dab74cc82c11825e10bdf3694ce05c099'
  name: MSKWithdraw
  code: verified
  code_url: https://etherscan.io/address/0x425f114dab74cc82c11825e10bdf3694ce05c099#code
  copies: 1
  upgradeable: 'no'
  admin: '0x51ea641038fc1f20d3ba7034c4c0b053f12b5647'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifyAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x425f114dab74cc82c11825e10bdf3694ce05c099'
  file: contracts/MSKWithdraw.sol
  line: 44
  has: recoverSigner(ethSignedMessageHash, signature) == m_Verify,
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x425f114dab74cc82c11825e10bdf3694ce05c099'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x425f114dab74cc82c11825e10bdf3694ce05c099'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x425f114dab74cc82c11825e10bdf3694ce05c099'
  file: contracts/MSKWithdraw.sol
  line: 126
  has: function setVerifyAddress
  says: setVerifyAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x425f114dab74cc82c11825e10bdf3694ce05c099'
  fn: getVerfiyAddress()(address)
  is: '0x27798f382f4ee811b12f79e5e3035fb5134b3dbf'
  says: The signer it keeps in storage is 0x27798f382f4ee811b12f79e5e3035fb5134b3dbf at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x27798f382f4ee811b12f79e5e3035fb5134b3dbf'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw (MSKWithdraw.sol:44) requires ecrecover == m_Verify, with no 1271 path. onlyOwner setVerifyAddress (line 126) replaces it, and the signer 0x2779\u20263dbf has no code at the block."
  claims: "f8048b45d9ed0a99958e89ecbbbf9962532161569342360dcae148fc0aacd09c"
related: []
---

## What happens

MSKWithdraw accepts a call to withdraw only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setVerifyAddress changes the signer.

## Evidence

- [withdraw](https://etherscan.io/address/0x425f114dab74cc82c11825e10bdf3694ce05c099#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifyAddress](https://etherscan.io/address/0x425f114dab74cc82c11825e10bdf3694ce05c099#code) changes the signer; only the owner can call it.
- The signer at the block is [0x2779…3dbf](https://etherscan.io/address/0x27798f382f4ee811b12f79e5e3035fb5134b3dbf), an account without code.

## Reviewer notes

### Mechanism

withdraw (contracts/MSKWithdraw.sol, line 36) recovers a signer on line 44 and tests it on line 44 against the signer it keeps in storage (getVerfiyAddress() returns 0x27798f382f4ee811b12f79e5e3035fb5134b3dbf). Neither isValidSignature selector is in the code, so that account is never asked. setVerifyAddress (contracts/MSKWithdraw.sol, line 126) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
