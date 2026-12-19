---
id: treasurecontract-dff3a0fb-rotate-signer-before-migrating
format: 2
title: 'TreasureContract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdff3a0fb729c66c185056972a8c39164b529d866'
  name: TreasureContract
  code: verified
  code_url: https://etherscan.io/address/0xdff3a0fb729c66c185056972a8c39164b529d866#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f125e835bbc9bbb77607c66de6d0d32339b936c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignatureSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdff3a0fb729c66c185056972a8c39164b529d866'
  file: TreasureContract.sol
  line: 54
  has: address signer = ecrecover(ethSignedMessageHash, v, r, s);
  says: claimReward recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdff3a0fb729c66c185056972a8c39164b529d866'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdff3a0fb729c66c185056972a8c39164b529d866'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xdff3a0fb729c66c185056972a8c39164b529d866'
  file: TreasureContract.sol
  line: 55
  has: require(signer == signatureSigner, "Bad signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xdff3a0fb729c66c185056972a8c39164b529d866'
  file: TreasureContract.sol
  line: 28
  has: function setSignatureSigner
  says: setSignatureSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdff3a0fb729c66c185056972a8c39164b529d866'
  fn: signatureSigner()(address)
  is: '0x4f125e835bbc9bbb77607c66de6d0d32339b936c'
  says: The signer it keeps in storage is 0x4f125e835bbc9bbb77607c66de6d0d32339b936c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4f125e835bbc9bbb77607c66de6d0d32339b936c'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimReward checks ecrecover against stored signatureSigner (lines 54-55), no 1271 path; owner-only setSignatureSigner (line 28) rotates it; signer 0x4f12\u2026936c is a codeless live EOA."
  claims: "f844f597ca1d56b37c0e8f376fdd79f57d6631b99f2e39835331b822c0f8e6e5"
related: []
---

## What happens

TreasureContract accepts a call to claimReward only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignatureSigner changes the signer.

## Evidence

- [claimReward](https://etherscan.io/address/0xdff3a0fb729c66c185056972a8c39164b529d866#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignatureSigner](https://etherscan.io/address/0xdff3a0fb729c66c185056972a8c39164b529d866#code) changes the signer.
- The signer at the block is [0x4f12…936c](https://etherscan.io/address/0x4f125e835bbc9bbb77607c66de6d0d32339b936c), an account without code.

## Reviewer notes

### Mechanism

claimReward (TreasureContract.sol, line 33) recovers a signer on line 54 and tests it on line 55 against the signer it keeps in storage (signatureSigner() returns 0x4f125e835bbc9bbb77607c66de6d0d32339b936c). Neither isValidSignature selector is in the code, so that account is never asked. setSignatureSigner (TreasureContract.sol, line 28) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
