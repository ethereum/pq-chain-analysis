---
id: cmdmaxverifycontract-3df06f35-rotate-signer-before-migrating
format: 2
title: 'CMDMAXVerifyContract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "No signer is configured. The owner can set one before verification is needed."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3df06f35245d0e2d4ffda81a9f332207be920b98'
  name: CMDMAXVerifyContract
  code: verified
  code_url: https://etherscan.io/address/0x3df06f35245d0e2d4ffda81a9f332207be920b98#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc09886ded2e4c8affb7c8d9139de199dfabac875'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use setSigner to configure a signing key before relying on verification; rotate it before migrating its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3df06f35245d0e2d4ffda81a9f332207be920b98'
  file: CMDMAXVerifyContract.sol
  line: 295
  has: address signer = recoverV4(from, to, contents, signature);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3df06f35245d0e2d4ffda81a9f332207be920b98'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3df06f35245d0e2d4ffda81a9f332207be920b98'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3df06f35245d0e2d4ffda81a9f332207be920b98'
  file: CMDMAXVerifyContract.sol
  line: 296
  has: return signer == _signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3df06f35245d0e2d4ffda81a9f332207be920b98'
  file: CMDMAXVerifyContract.sol
  line: 269
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-1
  source: '0x3df06f35245d0e2d4ffda81a9f332207be920b98'
  file: CMDMAXVerifyContract.sol
  line: 286
  has: ECDSA.recover
  says: recoverV4 uses checked signature recovery
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x3df06f35245d0e2d4ffda81a9f332207be920b98'
  file: CMDMAXVerifyContract.sol
  line: 269
  has: public onlyOwner
  says: Only the owner can set the signer
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x3df06f35245d0e2d4ffda81a9f332207be920b98'
  file: CMDMAXVerifyContract.sol
  line: 270
  has: _signer = signer
  says: The setter writes the signing address
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  storage: '0x3df06f35245d0e2d4ffda81a9f332207be920b98'
  slot: 1
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: The signer slot is zero
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x3df06f35245d0e2d4ffda81a9f332207be920b98'
  fn: owner()(address)
  is: '0xc09886ded2e4c8affb7c8d9139de199dfabac875'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (lines 295-296) accepts only the ECDSA-recovered stored _signer with no 1271 selector; setSigner (line 269) is onlyOwner and the owner is a live EOA (nonce 21)"
  claims: "18a43903a7d1e7aa42b1bb0bf3f6eefbef92e78ff14912f7fbfd4bdc18e353bb"
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checked recovery rejects invalid signatures and the signer slot is zero; the owner can install a signer."
  claims: "cb58368dbafe46e6c3658f4319677d57600a9fefe7326f8517b39cc322e3393e"
related: []
---

## What happens

CMDMAXVerifyContract has no signer, so no valid signature passes verify. The owner can configure a signer with setSigner. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [verify](https://etherscan.io/address/0x3df06f35245d0e2d4ffda81a9f332207be920b98#code) compares a recovered signer with the stored address, which is zero.
- [setSigner](https://etherscan.io/address/0x3df06f35245d0e2d4ffda81a9f332207be920b98#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

verify (CMDMAXVerifyContract.sol, line 289) recovers a signer on line 295 and tests it on line 296 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (CMDMAXVerifyContract.sol, line 269) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The verified storage layout assigns _signer to slot 1, offset 0. recoverV4 uses ECDSA.recover, which rejects invalid recovery.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
