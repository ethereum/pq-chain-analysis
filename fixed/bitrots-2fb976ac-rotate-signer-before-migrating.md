---
id: bitrots-2fb976ac-rotate-signer-before-migrating
format: 2
title: 'Bitrots: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fb976ac5084164c03bc97fcaac40fb8c62bea07'
  name: Bitrots
  code: verified
  code_url: https://etherscan.io/address/0x2fb976ac5084164c03bc97fcaac40fb8c62bea07#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd9afd5a8ac55a05e5668e052c2a2bbf178822240'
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
  source: '0x2fb976ac5084164c03bc97fcaac40fb8c62bea07'
  file: bitrots.sol
  line: 116
  has: address recovered = msgHash.toEthSignedMessageHash().recover(signature);
  says: freeMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2fb976ac5084164c03bc97fcaac40fb8c62bea07'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2fb976ac5084164c03bc97fcaac40fb8c62bea07'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x2fb976ac5084164c03bc97fcaac40fb8c62bea07'
  file: bitrots.sol
  line: 117
  has: if (recovered != signerAddress) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2fb976ac5084164c03bc97fcaac40fb8c62bea07'
  file: bitrots.sol
  line: 165
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2fb976ac5084164c03bc97fcaac40fb8c62bea07'
  fn: signerAddress()(address)
  is: '0xdde503d7bd2018e5eda04cac1bd1e687e135f58d'
  says: The signer it keeps in storage is 0xdde503d7bd2018e5eda04cac1bd1e687e135f58d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdde503d7bd2018e5eda04cac1bd1e687e135f58d'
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
reviews: []
related: []
---

## What happens

Bitrots accepts a call to freeMint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [freeMint](https://etherscan.io/address/0x2fb976ac5084164c03bc97fcaac40fb8c62bea07#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x2fb976ac5084164c03bc97fcaac40fb8c62bea07#code) changes the signer; only the owner can call it.
- The signer at the block is [0xdde5…f58d](https://etherscan.io/address/0xdde503d7bd2018e5eda04cac1bd1e687e135f58d), an account without code.

## Reviewer notes

### Mechanism

freeMint (bitrots.sol, line 99) recovers a signer on line 116 and tests it on line 117 against the signer it keeps in storage (signerAddress() returns 0xdde503d7bd2018e5eda04cac1bd1e687e135f58d). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (bitrots.sol, line 165) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
