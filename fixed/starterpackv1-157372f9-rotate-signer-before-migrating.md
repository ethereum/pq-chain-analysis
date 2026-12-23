---
id: starterpackv1-157372f9-rotate-signer-before-migrating
format: 2
title: 'StarterPackV1: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x157372f9d3c94609adfb967741a0afc0c1db1bbf'
  name: StarterPackV1
  code: verified
  code_url: https://etherscan.io/address/0x157372f9d3c94609adfb967741a0afc0c1db1bbf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigningWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x157372f9d3c94609adfb967741a0afc0c1db1bbf'
  file: src/StarterPack/PurchaseValidator.sol
  line: 45
  has: 'address signer = SigUtil.recover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hashedData)), '
  says: isPurchaseValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x157372f9d3c94609adfb967741a0afc0c1db1bbf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x157372f9d3c94609adfb967741a0afc0c1db1bbf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x157372f9d3c94609adfb967741a0afc0c1db1bbf'
  file: src/StarterPack/PurchaseValidator.sol
  line: 46
  has: return signer == _signingWallet;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x157372f9d3c94609adfb967741a0afc0c1db1bbf'
  file: src/StarterPack/PurchaseValidator.sol
  line: 57
  has: function updateSigningWallet
  says: updateSigningWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x157372f9d3c94609adfb967741a0afc0c1db1bbf'
  fn: getSigningWallet()(address)
  is: '0x3044719d139f866a44c988823513ecb93060bf1b'
  says: The signer it keeps in storage is 0x3044719d139f866a44c988823513ecb93060bf1b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3044719d139f866a44c988823513ecb93060bf1b'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isPurchaseValid compares SigUtil.recover (ecrecover) with the stored _signingWallet (PurchaseValidator.sol:45-46); updateSigningWallet (line 57) rotates it; the signer 0x3044\u2026bf1b has no code."
  claims: "e78dac4db7838368e852ece36d54f1cbf06e01713dd079160163b25d8e625e1c"
related: []
---

## What happens

StarterPackV1 accepts a call to isPurchaseValid only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigningWallet changes the signer.

## Evidence

- [isPurchaseValid](https://etherscan.io/address/0x157372f9d3c94609adfb967741a0afc0c1db1bbf#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigningWallet](https://etherscan.io/address/0x157372f9d3c94609adfb967741a0afc0c1db1bbf#code) changes the signer.
- The signer at the block is [0x3044…bf1b](https://etherscan.io/address/0x3044719d139f866a44c988823513ecb93060bf1b), an account without code.

## Reviewer notes

### Mechanism

isPurchaseValid (src/StarterPack/PurchaseValidator.sol, line 33) recovers a signer on line 45 and tests it on line 46 against the signer it keeps in storage (getSigningWallet() returns 0x3044719d139f866a44c988823513ecb93060bf1b). Neither isValidSignature selector is in the code, so that account is never asked. updateSigningWallet (src/StarterPack/PurchaseValidator.sol, line 57) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
