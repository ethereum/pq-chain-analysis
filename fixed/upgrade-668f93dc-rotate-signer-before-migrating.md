---
id: upgrade-668f93dc-rotate-signer-before-migrating
format: 2
title: 'Upgrade: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x668f93dc1d8fdb2a7fec7c5082a9149e3a23a9df'
  name: Upgrade
  code: verified
  code_url: https://etherscan.io/address/0x668f93dc1d8fdb2a7fec7c5082a9149e3a23a9df#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5fabb5765f11a08b9299cbfef2ad319e52dfb462'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setOwner2 before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x668f93dc1d8fdb2a7fec7c5082a9149e3a23a9df'
  file: Upgrade.sol
  line: 132
  has: address signer = recoverSigner(messageHash, _signature);
  says: burnBhc recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x668f93dc1d8fdb2a7fec7c5082a9149e3a23a9df'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x668f93dc1d8fdb2a7fec7c5082a9149e3a23a9df'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x668f93dc1d8fdb2a7fec7c5082a9149e3a23a9df'
  file: Upgrade.sol
  line: 133
  has: 'require(signer == owner2, "Upgrade: Signer is not owner2");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x668f93dc1d8fdb2a7fec7c5082a9149e3a23a9df'
  file: Upgrade.sol
  line: 93
  has: function setOwner2
  says: setOwner2 changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x668f93dc1d8fdb2a7fec7c5082a9149e3a23a9df'
  fn: owner2()(address)
  is: '0x4d16af321e8901df75b91a1b5ca15f22236c377d'
  says: The signer it keeps in storage is 0x4d16af321e8901df75b91a1b5ca15f22236c377d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4d16af321e8901df75b91a1b5ca15f22236c377d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: burnBhc requires ecrecover to equal stored owner2 (Upgrade.sol:132-133), no 1271 selector; setOwner2 (line 93) is onlyOwner and the owner is a live 7702-delegated account."
  claims: "01d02e0e20aaf8c6e9df14600720aa77af6ba2ffc0749cc09ea61fee9bd81490"
related: []
---

## What happens

Upgrade accepts a call to burnBhc only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setOwner2 changes the signer.

## Evidence

- [burnBhc](https://etherscan.io/address/0x668f93dc1d8fdb2a7fec7c5082a9149e3a23a9df#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOwner2](https://etherscan.io/address/0x668f93dc1d8fdb2a7fec7c5082a9149e3a23a9df#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4d16…377d](https://etherscan.io/address/0x4d16af321e8901df75b91a1b5ca15f22236c377d), an account without code.

## Reviewer notes

### Mechanism

burnBhc (Upgrade.sol, line 126) recovers a signer on line 132 and tests it on line 133 against the signer it keeps in storage (owner2() returns 0x4d16af321e8901df75b91a1b5ca15f22236c377d). Neither isValidSignature selector is in the code, so that account is never asked. setOwner2 (Upgrade.sol, line 93) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
