---
id: bridgeslime-0f905a23-rotate-signer-before-migrating
format: 2
title: 'BridgeSlime: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f905a23c916642fff85fb8d0f874b3e2ba5be37'
  name: BridgeSlime
  code: verified
  code_url: https://etherscan.io/address/0x0f905a23c916642fff85fb8d0f874b3e2ba5be37#code
  copies: 1
  admin: '0xb95fd2042d75ded4fca1223d6ca552e59f92306b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setOracleAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0f905a23c916642fff85fb8d0f874b3e2ba5be37'
  file: contracts/BridgeSlime.sol
  line: 103
  has: if (data.toEthSignedMessageHash().recover(signature) != oracleAddress) {
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0f905a23c916642fff85fb8d0f874b3e2ba5be37'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0f905a23c916642fff85fb8d0f874b3e2ba5be37'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0f905a23c916642fff85fb8d0f874b3e2ba5be37'
  file: contracts/BridgeSlime.sol
  line: 167
  has: function setOracleAddress
  says: setOracleAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0f905a23c916642fff85fb8d0f874b3e2ba5be37'
  fn: oracleAddress()(address)
  is: '0xecd0a0ea653be5c1f9936c3bcf06c7045b820a63'
  says: The signer it keeps in storage is 0xecd0a0ea653be5c1f9936c3bcf06c7045b820a63 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xecd0a0ea653be5c1f9936c3bcf06c7045b820a63'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim (BridgeSlime.sol:103) accepts only an ECDSA recovery equal to the stored oracleAddress, with no 1271 path; setOracleAddress (line 167) is onlyOwner, and the owner is a live EOA."
  claims: "6610d2071b620c9e7e7dbd6dc829cb529fd2b10d874162fe0ad1b3b14803d805"
related: []
---

## What happens

BridgeSlime accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setOracleAddress changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0x0f905a23c916642fff85fb8d0f874b3e2ba5be37#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOracleAddress](https://etherscan.io/address/0x0f905a23c916642fff85fb8d0f874b3e2ba5be37#code) changes the signer; only the owner can call it.
- The signer at the block is [0xecd0…0a63](https://etherscan.io/address/0xecd0a0ea653be5c1f9936c3bcf06c7045b820a63), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/BridgeSlime.sol, line 93) recovers a signer on line 103 and tests it on line 103 against the signer it keeps in storage (oracleAddress() returns 0xecd0a0ea653be5c1f9936c3bcf06c7045b820a63). Neither isValidSignature selector is in the code, so that account is never asked. setOracleAddress (contracts/BridgeSlime.sol, line 167) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
