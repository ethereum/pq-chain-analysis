---
id: oseanordermanagementv3-92acc74c-rotate-signer-before-migrating
format: 2
title: 'OseanOrderManagementV3: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92acc74ce90b68926eb883e11a087cbc569fd4ba'
  name: OseanOrderManagementV3
  code: verified
  code_url: https://etherscan.io/address/0x92acc74ce90b68926eb883e11a087cbc569fd4ba#code
  copies: 1
  upgradeable: 'no'
  admin: '0x12cc064fddf0c299c778536c0920bae20da19281'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setBackEndWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x92acc74ce90b68926eb883e11a087cbc569fd4ba'
  file: src/OseanOrderManagementV3.sol
  line: 226
  has: address recoveredSigner = ECDSA.recover(_messageHash, v, r, s);
  says: fullfillOrderEth recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x92acc74ce90b68926eb883e11a087cbc569fd4ba'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x92acc74ce90b68926eb883e11a087cbc569fd4ba'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x92acc74ce90b68926eb883e11a087cbc569fd4ba'
  file: src/OseanOrderManagementV3.sol
  line: 227
  has: require(recoveredSigner == backEndWallet, "Invalid signer");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x92acc74ce90b68926eb883e11a087cbc569fd4ba'
  file: src/OseanOrderManagementV3.sol
  line: 114
  has: function setBackEndWallet
  says: setBackEndWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x92acc74ce90b68926eb883e11a087cbc569fd4ba'
  fn: backEndWallet()(address)
  is: '0x92386bc20fa92c1dd257ae250f78ddbcb5b284fd'
  says: The signer it keeps in storage is 0x92386bc20fa92c1dd257ae250f78ddbcb5b284fd at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x92386bc20fa92c1dd257ae250f78ddbcb5b284fd'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: fullfillOrderEth recovers with ECDSA (line 226) and requires backEndWallet (227), a codeless account; the owner (a live EOA) can replace it with setBackEndWallet (line 114). There is no ERC-1271 path."
  claims: "b8433358f4ca1fe754958f0aa2afcefd530f0ba29b31f92100fee04db8122a6f"
related: []
---

## What happens

OseanOrderManagementV3 accepts a call to fullfillOrderEth only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setBackEndWallet changes the signer.

## Evidence

- [fullfillOrderEth](https://etherscan.io/address/0x92acc74ce90b68926eb883e11a087cbc569fd4ba#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setBackEndWallet](https://etherscan.io/address/0x92acc74ce90b68926eb883e11a087cbc569fd4ba#code) changes the signer; only the owner can call it.
- The signer at the block is [0x9238…84fd](https://etherscan.io/address/0x92386bc20fa92c1dd257ae250f78ddbcb5b284fd), an account without code.

## Reviewer notes

### Mechanism

fullfillOrderEth (src/OseanOrderManagementV3.sol, line 190) recovers a signer on line 226 and tests it on line 227 against the signer it keeps in storage (backEndWallet() returns 0x92386bc20fa92c1dd257ae250f78ddbcb5b284fd). Neither isValidSignature selector is in the code, so that account is never asked. setBackEndWallet (src/OseanOrderManagementV3.sol, line 114) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
