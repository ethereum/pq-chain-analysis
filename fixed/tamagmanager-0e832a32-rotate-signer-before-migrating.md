---
id: tamagmanager-0e832a32-rotate-signer-before-migrating
format: 2
title: 'TAMAGManager: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e832a32a16a24de81becfc9bc66418665e1671b'
  name: TAMAGManager
  code: verified
  code_url: https://etherscan.io/address/0x0e832a32a16a24de81becfc9bc66418665e1671b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc2884de64ceff15211bb884a1e84f5aead9fdc7c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0e832a32a16a24de81becfc9bc66418665e1671b'
  file: TAMAGManager.sol
  line: 1933
  has: address signer = ecrecover(hashInSignature, v, r, s);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0e832a32a16a24de81becfc9bc66418665e1671b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0e832a32a16a24de81becfc9bc66418665e1671b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0e832a32a16a24de81becfc9bc66418665e1671b'
  file: TAMAGManager.sol
  line: 1934
  has: require(signer == signerAddress, "Error signer");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0e832a32a16a24de81becfc9bc66418665e1671b'
  file: TAMAGManager.sol
  line: 1903
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0e832a32a16a24de81becfc9bc66418665e1671b'
  fn: signerAddress()(address)
  is: '0x8ef9a1a12e0b7e92f11d112f51ae1054ddc0e37d'
  says: The signer it keeps in storage is 0x8ef9a1a12e0b7e92f11d112f51ae1054ddc0e37d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8ef9a1a12e0b7e92f11d112f51ae1054ddc0e37d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (lines 1933-1934) checks ecrecover against stored signerAddress 0x8ef9\u2026e37d, which has no code; the live owner can replace it with setSignerAddress (line 1903); no ERC-1271 path."
  claims: "df93c2e33f71dc424ce8528fc88f3256ef843cd8f2dc22cce63ee25b803273da"
related: []
---

## What happens

TAMAGManager checks an ECDSA signature in verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [verify](https://etherscan.io/address/0x0e832a32a16a24de81becfc9bc66418665e1671b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x0e832a32a16a24de81becfc9bc66418665e1671b#code) changes the signer; only the owner can call it.
- The signer at the block is [0x8ef9…e37d](https://etherscan.io/address/0x8ef9a1a12e0b7e92f11d112f51ae1054ddc0e37d), an account without code.

## Reviewer notes

### Mechanism

verify (TAMAGManager.sol, line 1932) recovers a signer on line 1933 and tests it on line 1934 against the signer it keeps in storage (signerAddress() returns 0x8ef9a1a12e0b7e92f11d112f51ae1054ddc0e37d). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (TAMAGManager.sol, line 1903) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
