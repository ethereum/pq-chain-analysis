---
id: creditvault-6ef31f9b-rotate-signer-before-migrating
format: 2
title: 'CreditVault: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ef31f9b931c69aa95b26b543967e67425b34d68'
  name: CreditVault
  code: verified
  code_url: https://etherscan.io/address/0x6ef31f9b931c69aa95b26b543967e67425b34d68#code
  copies: 1
  admin: '0xcafe1fc8fe3a9ea448a91ac458a38dbb331b08e6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateAuthProvider before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6ef31f9b931c69aa95b26b543967e67425b34d68'
  file: contracts/CreditVault.sol
  line: 122
  has: address signer = getSigner(message, _v, _r, _s);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6ef31f9b931c69aa95b26b543967e67425b34d68'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6ef31f9b931c69aa95b26b543967e67425b34d68'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6ef31f9b931c69aa95b26b543967e67425b34d68'
  file: contracts/CreditVault.sol
  line: 124
  has: require(signer == authProvider, "invalid claim ticket");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6ef31f9b931c69aa95b26b543967e67425b34d68'
  file: contracts/CreditVault.sol
  line: 58
  has: function updateAuthProvider
  says: updateAuthProvider changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6ef31f9b931c69aa95b26b543967e67425b34d68'
  fn: authProvider()(address)
  is: '0x33487c161eae0cc037f8cdce4d07498accbd4dd3'
  says: The signer it keeps in storage is 0x33487c161eae0cc037f8cdce4d07498accbd4dd3 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x33487c161eae0cc037f8cdce4d07498accbd4dd3'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim recovers via ecrecover (line 122) and requires authProvider (124); owner-only updateAuthProvider (58) replaces it; signer 0x3348\u20264dd3 has no code; no 1271 selector"
  claims: "285b1971dfc2778a8e49730ed4e90d08ca5aa5f4980c8668f7cba758fac4ffb3"
related: []
---

## What happens

CreditVault accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateAuthProvider changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0x6ef31f9b931c69aa95b26b543967e67425b34d68#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateAuthProvider](https://etherscan.io/address/0x6ef31f9b931c69aa95b26b543967e67425b34d68#code) changes the signer; only the owner can call it.
- The signer at the block is [0x3348…4dd3](https://etherscan.io/address/0x33487c161eae0cc037f8cdce4d07498accbd4dd3), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/CreditVault.sol, line 109) recovers a signer on line 122 and tests it on line 124 against the signer it keeps in storage (authProvider() returns 0x33487c161eae0cc037f8cdce4d07498accbd4dd3). Neither isValidSignature selector is in the code, so that account is never asked. updateAuthProvider (contracts/CreditVault.sol, line 58) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
