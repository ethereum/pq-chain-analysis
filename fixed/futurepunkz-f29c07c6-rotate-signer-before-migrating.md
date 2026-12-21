---
id: futurepunkz-f29c07c6-rotate-signer-before-migrating
format: 2
title: 'FuturePunkz: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf29c07c60f71276d80062443644787cb587eae46'
  name: FuturePunkz
  code: verified
  code_url: https://etherscan.io/address/0xf29c07c60f71276d80062443644787cb587eae46#code
  copies: 1
  upgradeable: 'no'
  admin: '0x59e61fea5b997e05014ded87e6f69e61c878abf0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWhitelistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf29c07c60f71276d80062443644787cb587eae46'
  file: contracts/FuturePunkz.sol
  line: 61
  has: getSigner(msg.sender, _signedQty, _signature) == whitelistSigner,
  says: presalesMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf29c07c60f71276d80062443644787cb587eae46'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf29c07c60f71276d80062443644787cb587eae46'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf29c07c60f71276d80062443644787cb587eae46'
  file: contracts/FuturePunkz.sol
  line: 40
  has: function setWhitelistSigner
  says: setWhitelistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xf29c07c60f71276d80062443644787cb587eae46'
  file: 'FuturePunkz.sol'
  line: 64
  has: 'require(isPresalesActivated, "Presales is closed");'
  says: 'presalesMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xf29c07c60f71276d80062443644787cb587eae46'
  fn: 'isPresalesActivated()(bool)'
  is: false
  says: 'isPresalesActivated at the block: presalesMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xf29c07c60f71276d80062443644787cb587eae46'
  file: 'FuturePunkz.sol'
  lines: [130, 131]
  has: 'function togglePresalesStatus() external onlyOwner { isPresalesActivated = !isPresalesActivated;'
  says: 'the owner can turn it on with togglePresalesStatus'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xf29c07c60f71276d80062443644787cb587eae46'
  fn: 'owner()(address)'
  is: '0x59e61fea5b997e05014ded87e6f69e61c878abf0'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: presalesMint (FuturePunkz.sol:61) checks ECDSA.recover against stored whitelistSigner, with no 1271 selector; owner-only setWhitelistSigner (line 40) replaces it, and the owner account is live."
  claims: "ea6518abb7dfd70693d6cc1f157a1b883b89ed8d5bce1f586ed8f83fefe848bb"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presalesMint is shut at the block (isPresalesActivated() read; FuturePunkz.sol:64); the owner can reopen it with togglePresalesStatus (line 130); recovery against the signer, no 1271 selector."
  claims: "c97840c4060a2135b4695e51ffcb7d04d6a1486fe9dc6a557baa77472b61f7de"
related: []
---

## What happens

FuturePunkz's presalesMint checks the stored signer's ECDSA signature, and at the block presalesMint is shut: the presale is off. The owner can turn it on; then a signer that takes real code breaks presalesMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [presalesMint](https://etherscan.io/address/0xf29c07c60f71276d80062443644787cb587eae46#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSigner](https://etherscan.io/address/0xf29c07c60f71276d80062443644787cb587eae46#code) changes the signer; only the owner can call it.
- At the block the presale is off; the owner can turn it on with [togglePresalesStatus](https://etherscan.io/address/0xf29c07c60f71276d80062443644787cb587eae46#code).

## Reviewer notes

### Mechanism

presalesMint (contracts/FuturePunkz.sol, line 55) recovers a signer on line 61 and tests it on line 61 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigner (contracts/FuturePunkz.sol, line 40) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresalesActivated() is false, so presalesMint reverts at line 64. The owner, an account without code that has sent transactions, can turn it on with togglePresalesStatus (line 130); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
