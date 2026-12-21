---
id: tbone-be5532cc-rotate-signer-before-migrating
format: 2
title: 'TBone: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe5532cc8891719433dd1f84ba2216c3607a995c'
  name: TBone
  code: verified
  code_url: https://etherscan.io/address/0xbe5532cc8891719433dd1f84ba2216c3607a995c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a4e2c87d4dcccdaba1df83fdb13fde1b4b9feda'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbe5532cc8891719433dd1f84ba2216c3607a995c'
  file: contracts/TBone.sol
  line: 116
  has: return ECDSA.recover(digest, sig) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbe5532cc8891719433dd1f84ba2216c3607a995c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbe5532cc8891719433dd1f84ba2216c3607a995c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbe5532cc8891719433dd1f84ba2216c3607a995c'
  file: contracts/TBone.sol
  line: 105
  has: function setSigner
  says: setSigner changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isAuthorized (TBone.sol:116) compares ECDSA.recover with stored signer, no 1271 selector; onlyOwner setSigner (line 105) rotates it and owner is a live EOA (nonce 65)."
  claims: "794725fc45c496ed3a4291d4c0f47d406641723e037a2c8635d62f4993813a49"
related: []
---

## What happens

TBone checks an ECDSA signature in isAuthorized and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [isAuthorized](https://etherscan.io/address/0xbe5532cc8891719433dd1f84ba2216c3607a995c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xbe5532cc8891719433dd1f84ba2216c3607a995c#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

isAuthorized (contracts/TBone.sol, line 115) recovers a signer on line 116 and tests it on line 116 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/TBone.sol, line 105) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
