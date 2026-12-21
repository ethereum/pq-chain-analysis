---
id: bitmapregistryminter-ad33ebad-rotate-signer-before-migrating
format: 2
title: 'BitmapRegistryMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad33ebad59cbbcb2768d9a46f25442085819e460'
  name: BitmapRegistryMinter
  code: verified
  code_url: https://etherscan.io/address/0xad33ebad59cbbcb2768d9a46f25442085819e460#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9a21be2964180254724a3a48b68608463175bde1'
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
  source: '0xad33ebad59cbbcb2768d9a46f25442085819e460'
  file: contracts/BitmapRegistryMinter.sol
  line: 306
  has: return ethSignedMessageHash.recover(signature) == signerAddress;
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xad33ebad59cbbcb2768d9a46f25442085819e460'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xad33ebad59cbbcb2768d9a46f25442085819e460'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xad33ebad59cbbcb2768d9a46f25442085819e460'
  file: contracts/BitmapRegistryMinter.sol
  line: 478
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xad33ebad59cbbcb2768d9a46f25442085819e460'
  fn: signerAddress()(address)
  is: '0xbc152a059586d4cd2cd13261ac79ee08b06603f2'
  says: The signer it keeps in storage is 0xbc152a059586d4cd2cd13261ac79ee08b06603f2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbc152a059586d4cd2cd13261ac79ee08b06603f2'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySignature (line 306) compares the ECDSA-recovered address with stored signerAddress, no 1271 selector; owner-only setSignerAddress (478) rotates it; signer 0xbc15\u202603f2 has no code."
  claims: "65d6e233b7b582a93fdb6a9b7b871284c4eeffe75a58bdb817b900fdfc8c402d"
related: []
---

## What happens

BitmapRegistryMinter checks an ECDSA signature in _verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xad33ebad59cbbcb2768d9a46f25442085819e460#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xad33ebad59cbbcb2768d9a46f25442085819e460#code) changes the signer; only the owner can call it.
- The signer at the block is [0xbc15…03f2](https://etherscan.io/address/0xbc152a059586d4cd2cd13261ac79ee08b06603f2), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/BitmapRegistryMinter.sol, line 291) recovers a signer on line 306 and tests it on line 306 against the signer it keeps in storage (signerAddress() returns 0xbc152a059586d4cd2cd13261ac79ee08b06603f2). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/BitmapRegistryMinter.sol, line 478) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
