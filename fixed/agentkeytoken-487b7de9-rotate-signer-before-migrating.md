---
id: agentkeytoken-487b7de9-rotate-signer-before-migrating
format: 2
title: 'AgentKeyToken: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x487b7de9194f40923a88b9c2c2d9b87fd471cb33'
  name: AgentKeyToken
  code: verified
  code_url: https://etherscan.io/address/0x487b7de9194f40923a88b9c2c2d9b87fd471cb33#code
  copies: 1
  upgradeable: 'no'
  admin: '0xedb12e27be18a9145cf801cf84ed457dc9c69205'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x487b7de9194f40923a88b9c2c2d9b87fd471cb33'
  file: contracts/remix/contracts/AgentKeyToken.sol
  line: 77
  has: require(digest.recover(signature) == mintSigner, "bad sig");
  says: mintWithAuth recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x487b7de9194f40923a88b9c2c2d9b87fd471cb33'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x487b7de9194f40923a88b9c2c2d9b87fd471cb33'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x487b7de9194f40923a88b9c2c2d9b87fd471cb33'
  file: contracts/remix/contracts/AgentKeyToken.sol
  line: 114
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x487b7de9194f40923a88b9c2c2d9b87fd471cb33'
  fn: mintSigner()(address)
  is: '0x62f8e296b3754aec097de18d52dcb2c4aab799d0'
  says: The signer it keeps in storage is 0x62f8e296b3754aec097de18d52dcb2c4aab799d0 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x62f8e296b3754aec097de18d52dcb2c4aab799d0'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 77 compares the ECDSA-recovered signer with the stored mintSigner. Neither 1271 selector is in the code, the owner can change mintSigner through setMintSigner (line 114), and the signer 0x62f8\u2026 has no code."
  claims: "797d728436b746248173c4700d8391723e45e3a7d06e9100495ef32b081e7920"
related: []
---

## What happens

AgentKeyToken accepts a call to mintWithAuth only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setMintSigner changes the signer.

## Evidence

- [mintWithAuth](https://etherscan.io/address/0x487b7de9194f40923a88b9c2c2d9b87fd471cb33#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintSigner](https://etherscan.io/address/0x487b7de9194f40923a88b9c2c2d9b87fd471cb33#code) changes the signer; only the owner can call it.
- The signer at the block is [0x62f8…99d0](https://etherscan.io/address/0x62f8e296b3754aec097de18d52dcb2c4aab799d0), an account without code.

## Reviewer notes

### Mechanism

mintWithAuth (contracts/remix/contracts/AgentKeyToken.sol, line 65) recovers a signer on line 77 and tests it on line 77 against the signer it keeps in storage (mintSigner() returns 0x62f8e296b3754aec097de18d52dcb2c4aab799d0). Neither isValidSignature selector is in the code, so that account is never asked. setMintSigner (contracts/remix/contracts/AgentKeyToken.sol, line 114) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
