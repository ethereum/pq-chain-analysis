---
id: metabeasts-62cf887b-rotate-signer-before-migrating
format: 2
title: 'MetaBeasts: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The private sale is closed. If the team wallet reopens it, a signer with real code breaks private buys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62cf887b0084ea2adbce95f15dd6e8547ab53f50'
  name: MetaBeasts
  code: verified
  code_url: https://etherscan.io/address/0x62cf887b0084ea2adbce95f15dd6e8547ab53f50#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2007261e1c354c71cc1fc9597871d5f898339126'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 60
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x62cf887b0084ea2adbce95f15dd6e8547ab53f50'
  file: MetaBeasts.sol
  line: 1681
  has: return PRIVATE_SIGNER == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x62cf887b0084ea2adbce95f15dd6e8547ab53f50'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x62cf887b0084ea2adbce95f15dd6e8547ab53f50'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x62cf887b0084ea2adbce95f15dd6e8547ab53f50'
  file: MetaBeasts.sol
  line: 1880
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x717ad60d9de30f63bf75df899155c332e4552cf2'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x62cf887b0084ea2adbce95f15dd6e8547ab53f50'
  file: 'MetaBeasts.sol'
  line: 1741
  has: 'require(privateLive, "MINT_CLOSED");'
  says: 'privateBuy, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x62cf887b0084ea2adbce95f15dd6e8547ab53f50'
  fn: 'privateLive()(bool)'
  is: false
  says: 'At the block privateLive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x62cf887b0084ea2adbce95f15dd6e8547ab53f50'
  file: 'MetaBeasts.sol'
  lines:
  - 1872
  - 1873
  has: 'function togglePrivateStatus() external onlyTeam {'
  says: 'The owner can reopen it with togglePrivateStatus'
  for:
  - what
  - evidence-2
  - notes
- id: team-wallet
  call: '0x62cf887b0084ea2adbce95f15dd6e8547ab53f50'
  fn: 'teamWallet()(address)'
  is: '0x8f2232d2c9480fd38570562dc2b437c9e9c7f944'
  says: 'The team wallet is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateBuy requires privateLive (line 1741), which is false; togglePrivateStatus is onlyTeam and teamWallet() is an account without code. Every claim is backed."
  claims: "33fcaaf06ab1f81a8b0704b051f26630a47ac6e7e04818619cff24b0a4a23b77"
related: []
---

## What happens

MetaBeasts checks the signer's ECDSA signature for private buys, but the private sale is closed. The team wallet can reopen it; then a signer that takes real code breaks private buys. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x62cf887b0084ea2adbce95f15dd6e8547ab53f50#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and togglePrivateStatus](https://etherscan.io/address/0x62cf887b0084ea2adbce95f15dd6e8547ab53f50#code) change the signer and reopen the private sale, which is closed; the team wallet can reopen it.
- The address recovered in its latest signature check on record is [0x717a…2cf2](https://etherscan.io/address/0x717ad60d9de30f63bf75df899155c332e4552cf2), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (MetaBeasts.sol, line 1679) recovers a signer on line 1681 and tests it on line 1681 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (MetaBeasts.sol, line 1880) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateLive() is false, so privateBuy and the other signed entry revert at lines 1741 and 1753. togglePrivateStatus (line 1872) needs the team wallet, an account without code that has sent transactions; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
