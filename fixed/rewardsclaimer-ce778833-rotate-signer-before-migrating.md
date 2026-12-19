---
id: rewardsclaimer-ce778833-rotate-signer-before-migrating
format: 2
title: 'RewardsClaimer: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce7788338f97779373cdf021ac67efa4946aab1a'
  name: RewardsClaimer
  code: verified
  code_url: https://etherscan.io/address/0xce7788338f97779373cdf021ac67efa4946aab1a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ff96efeefe8b2339c425bc3b2e0dd8452d43b60'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateManager before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xce7788338f97779373cdf021ac67efa4946aab1a'
  file: src/RewardsClaimer.sol
  line: 110
  has: (address signer, ) = _recoverSigner(user, amount, signature);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xce7788338f97779373cdf021ac67efa4946aab1a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xce7788338f97779373cdf021ac67efa4946aab1a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xce7788338f97779373cdf021ac67efa4946aab1a'
  file: src/RewardsClaimer.sol
  line: 111
  has: if (signer != manager) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xce7788338f97779373cdf021ac67efa4946aab1a'
  file: src/RewardsClaimer.sol
  line: 150
  has: function updateManager
  says: updateManager changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xce7788338f97779373cdf021ac67efa4946aab1a'
  fn: manager()(address)
  is: '0xc5e94747bbd07233e6d655ef6425c59014981770'
  says: The signer it keeps in storage is 0xc5e94747bbd07233e6d655ef6425c59014981770 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc5e94747bbd07233e6d655ef6425c59014981770'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: The source settles it: claim (line 110) recovers the ECDSA signer and line 111 requires it to equal manager, which onlyOwner updateManager (line 150) sets. manager is a code-less account."
  claims: "d915340a62cef7110ed3763cefe668f165e97749654462fc611c257e4a7c5525"
related: []
---

## What happens

RewardsClaimer accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateManager changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0xce7788338f97779373cdf021ac67efa4946aab1a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateManager](https://etherscan.io/address/0xce7788338f97779373cdf021ac67efa4946aab1a#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc5e9…1770](https://etherscan.io/address/0xc5e94747bbd07233e6d655ef6425c59014981770), an account without code.

## Reviewer notes

### Mechanism

claim (src/RewardsClaimer.sol, line 102) recovers a signer on line 110 and tests it on line 111 against the signer it keeps in storage (manager() returns 0xc5e94747bbd07233e6d655ef6425c59014981770). Neither isValidSignature selector is in the code, so that account is never asked. updateManager (src/RewardsClaimer.sol, line 150) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
