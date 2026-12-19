---
id: loanmanager-c8ae8d9b-rotate-signer-before-migrating
format: 2
title: 'LoanManager: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8ae8d9b5d06f0eafc94ba43e119b81a300f2097'
  name: LoanManager
  code: verified
  code_url: https://etherscan.io/address/0xc8ae8d9b5d06f0eafc94ba43e119b81a300f2097#code
  copies: 1
  upgradeable: 'no'
  admin: '0x08eb551b8cc54bdf033a74541a0e8a1a330509f2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setReceiver before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc8ae8d9b5d06f0eafc94ba43e119b81a300f2097'
  file: contracts/LoanManager.sol
  line: 89
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: executeLoan recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc8ae8d9b5d06f0eafc94ba43e119b81a300f2097'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc8ae8d9b5d06f0eafc94ba43e119b81a300f2097'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc8ae8d9b5d06f0eafc94ba43e119b81a300f2097'
  file: contracts/LoanManager.sol
  line: 90
  has: if (signer != receiverWallet) revert InvalidLoanSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc8ae8d9b5d06f0eafc94ba43e119b81a300f2097'
  file: contracts/LoanManager.sol
  line: 140
  has: function setReceiver
  says: setReceiver changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc8ae8d9b5d06f0eafc94ba43e119b81a300f2097'
  fn: receiverWallet()(address)
  is: '0x65eca235e51a71c850f91af2852c00596073f649'
  says: The signer it keeps in storage is 0x65eca235e51a71c850f91af2852c00596073f649 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x65eca235e51a71c850f91af2852c00596073f649'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: executeLoan recovers with ECDSA (LoanManager.sol:89) and requires receiverWallet (:90), no 1271 selector; onlyOwner setReceiver (:140) rotates it; signer 0x65ec\u2026f649 has no code."
  claims: "428474f9df167b2728f6568b066a9975be652e157383a35a9781e77879423471"
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run clean at block 26438999: executeLoan recovers (LoanManager.sol:89) and requires receiverWallet (:90), no 1271 selector, onlyOwner setReceiver (:140) rotates, signer 0x65ec\u2026f649 codeless."
  claims: "f7dc879f578fc753d2d93772d212f4bdb626b49052475f5554aa350f3f9344d1"
related: []
---

## What happens

LoanManager accepts a call to executeLoan only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setReceiver changes the signer.

## Evidence

- [executeLoan](https://etherscan.io/address/0xc8ae8d9b5d06f0eafc94ba43e119b81a300f2097#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setReceiver](https://etherscan.io/address/0xc8ae8d9b5d06f0eafc94ba43e119b81a300f2097#code) changes the signer; only the owner can call it.
- The signer at the block is [0x65ec…f649](https://etherscan.io/address/0x65eca235e51a71c850f91af2852c00596073f649), an account without code.

## Reviewer notes

### Mechanism

executeLoan (contracts/LoanManager.sol, line 62) recovers a signer on line 89 and tests it on line 90 against the signer it keeps in storage (receiverWallet() returns 0x65eca235e51a71c850f91af2852c00596073f649). Neither isValidSignature selector is in the code, so that account is never asked. setReceiver (contracts/LoanManager.sol, line 140) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
