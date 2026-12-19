---
id: oraclepof-50c2ef65-rotate-signer-before-migrating
format: 2
title: 'OraclePoF: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50c2ef652ad055ad3ce7ffdb08b54ddd8a52357e'
  name: OraclePoF
  code: verified
  code_url: https://etherscan.io/address/0x50c2ef652ad055ad3ce7ffdb08b54ddd8a52357e#code
  copies: 2
  family: 85f0243865e3a4bad7729676fcdbd0cd
  upgradeable: 'no'
  admin: '0x05f5ad347dd18d7e6235e7b2f99e14592a5cca23'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setBankPublicKey before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x50c2ef652ad055ad3ce7ffdb08b54ddd8a52357e'
  file: contracts/OraclePoF.sol
  line: 129
  has: address signer = ECDSA.recover(digest, bankSig);
  says: verifyAndMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x50c2ef652ad055ad3ce7ffdb08b54ddd8a52357e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x50c2ef652ad055ad3ce7ffdb08b54ddd8a52357e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x50c2ef652ad055ad3ce7ffdb08b54ddd8a52357e'
  file: contracts/OraclePoF.sol
  line: 130
  has: 'require(signer == bankPublicKey, "OPF: invalid bank sig");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x50c2ef652ad055ad3ce7ffdb08b54ddd8a52357e'
  file: contracts/OraclePoF.sol
  line: 70
  has: function setBankPublicKey
  says: setBankPublicKey changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x50c2ef652ad055ad3ce7ffdb08b54ddd8a52357e'
  fn: bankPublicKey()(address)
  is: '0xab80712ebf19c2f906866c0b984df4c3b6e74284'
  says: The signer it keeps in storage is 0xab80712ebf19c2f906866c0b984df4c3b6e74284 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xab80712ebf19c2f906866c0b984df4c3b6e74284'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyAndMint checks ECDSA.recover against the stored bankPublicKey (OraclePoF.sol:129-130) with no ERC-1271 path; the owner's setBankPublicKey (line 70) replaces it; the signer is a 7702 delegation."
  claims: "cd6550d77caa4bc2a4dbc7ecdc88cd0daa0c41d2d53dd7769bf5200b89f9531d"
related: []
---

## What happens

OraclePoF accepts a call to verifyAndMint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setBankPublicKey changes the signer.

## Evidence

- [verifyAndMint](https://etherscan.io/address/0x50c2ef652ad055ad3ce7ffdb08b54ddd8a52357e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setBankPublicKey](https://etherscan.io/address/0x50c2ef652ad055ad3ce7ffdb08b54ddd8a52357e#code) changes the signer; only the owner can call it.
- The signer at the block is [0xab80…4284](https://etherscan.io/address/0xab80712ebf19c2f906866c0b984df4c3b6e74284), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

verifyAndMint (contracts/OraclePoF.sol, line 111) recovers a signer on line 129 and tests it on line 130 against the signer it keeps in storage (bankPublicKey() returns 0xab80712ebf19c2f906866c0b984df4c3b6e74284). Neither isValidSignature selector is in the code, so that account is never asked. setBankPublicKey (contracts/OraclePoF.sol, line 70) writes it. The signer's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
