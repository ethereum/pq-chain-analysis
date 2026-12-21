---
id: seasonrewarddistributor-90cda43b-rotate-signer-before-migrating
format: 2
title: 'SeasonRewardDistributor: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90cda43be19d12e63a9ed2fccbba8134374d4a6b'
  name: SeasonRewardDistributor
  code: verified
  code_url: https://etherscan.io/address/0x90cda43be19d12e63a9ed2fccbba8134374d4a6b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfc62319bcdfedb6e55295f3723005593b16a3f9c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateAccountManager before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x90cda43be19d12e63a9ed2fccbba8134374d4a6b'
  file: contracts/distribute/Distributor.sol
  line: 59
  has: address signer = ECDSA.recover(
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x90cda43be19d12e63a9ed2fccbba8134374d4a6b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x90cda43be19d12e63a9ed2fccbba8134374d4a6b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x90cda43be19d12e63a9ed2fccbba8134374d4a6b'
  file: contracts/distribute/Distributor.sol
  line: 65
  has: require(signer == accountManager, "signer is not the account manager");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x90cda43be19d12e63a9ed2fccbba8134374d4a6b'
  file: contracts/distribute/Distributor.sol
  line: 33
  has: function updateAccountManager
  says: updateAccountManager changes the signer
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim recovers with ECDSA (Distributor.sol:59) and requires accountManager (line 65), there is no 1271 selector, and onlyOwner updateAccountManager (line 33) rotates it; the owner is a live EOA."
  claims: "0d9ce2cd67fea7f60529ac5af94f2871e14dc826c321bac2b401c2880dc1fb58"
related: []
---

## What happens

SeasonRewardDistributor accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateAccountManager changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0x90cda43be19d12e63a9ed2fccbba8134374d4a6b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateAccountManager](https://etherscan.io/address/0x90cda43be19d12e63a9ed2fccbba8134374d4a6b#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

claim (contracts/distribute/Distributor.sol, line 50) recovers a signer on line 59 and tests it on line 65 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateAccountManager (contracts/distribute/Distributor.sol, line 33) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
