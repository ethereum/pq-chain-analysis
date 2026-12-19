---
id: otcdesk-f7f7c652-rotate-signer-before-migrating
format: 2
title: 'OTCDesk: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7f7c652bd1b795c803c3e4920ed592b277ef3b8'
  name: OTCDesk
  code: verified
  code_url: https://etherscan.io/address/0xf7f7c652bd1b795c803c3e4920ed592b277ef3b8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1bda9d0e8dbd9b1eb353c50e1470da355b3fd444'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf7f7c652bd1b795c803c3e4920ed592b277ef3b8'
  file: OTCDesk.sol
  line: 1635
  has: address signer = ECDSA.recover(msgHash, v, r, s);
  says: validateHash recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf7f7c652bd1b795c803c3e4920ed592b277ef3b8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf7f7c652bd1b795c803c3e4920ed592b277ef3b8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf7f7c652bd1b795c803c3e4920ed592b277ef3b8'
  file: OTCDesk.sol
  line: 1636
  has: hashStatus[hash] = true;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf7f7c652bd1b795c803c3e4920ed592b277ef3b8'
  file: OTCDesk.sol
  line: 1661
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf7f7c652bd1b795c803c3e4920ed592b277ef3b8'
  fn: signerAddress()(address)
  is: '0x01405dd4b10380f7dd9efc6615d3738b6d0bb59d'
  says: The signer it keeps in storage is 0x01405dd4b10380f7dd9efc6615d3738b6d0bb59d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x01405dd4b10380f7dd9efc6615d3738b6d0bb59d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateHash recovers via ECDSA (line 1635) and returns signer == signerAddress (line 1638); no 1271 selector; onlyOwner updateSigner (1661) sets it; signer 0x0140\u2026b59d has no code"
  claims: "e4e9780847ba5652d499c983a17b311921d6d975a38d9e412a1eaf3ea9947b4c"
related: []
---

## What happens

OTCDesk checks an ECDSA signature in validateHash and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [validateHash](https://etherscan.io/address/0xf7f7c652bd1b795c803c3e4920ed592b277ef3b8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0xf7f7c652bd1b795c803c3e4920ed592b277ef3b8#code) changes the signer; only the owner can call it.
- The signer at the block is [0x0140…b59d](https://etherscan.io/address/0x01405dd4b10380f7dd9efc6615d3738b6d0bb59d), an account without code.

## Reviewer notes

### Mechanism

validateHash (OTCDesk.sol, line 1614) recovers a signer on line 1635 and tests it on line 1636 against the signer it keeps in storage (signerAddress() returns 0x01405dd4b10380f7dd9efc6615d3738b6d0bb59d). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (OTCDesk.sol, line 1661) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
