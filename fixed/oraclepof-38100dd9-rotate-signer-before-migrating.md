---
id: oraclepof-38100dd9-rotate-signer-before-migrating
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
  address: '0x38100dd98c87d2cead8c0ff630f0d9f0ddd55a23'
  name: OraclePoF
  code: verified
  code_url: https://etherscan.io/address/0x38100dd98c87d2cead8c0ff630f0d9f0ddd55a23#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setBankPublicKey before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x38100dd98c87d2cead8c0ff630f0d9f0ddd55a23'
  file: contracts/OraclePoF.sol
  line: 129
  has: address signer = ECDSA.recover(digest, bankSig);
  says: verifyAndMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x38100dd98c87d2cead8c0ff630f0d9f0ddd55a23'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x38100dd98c87d2cead8c0ff630f0d9f0ddd55a23'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x38100dd98c87d2cead8c0ff630f0d9f0ddd55a23'
  file: contracts/OraclePoF.sol
  line: 130
  has: 'require(signer == bankPublicKey, "OPF: invalid bank sig");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x38100dd98c87d2cead8c0ff630f0d9f0ddd55a23'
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
  call: '0x38100dd98c87d2cead8c0ff630f0d9f0ddd55a23'
  fn: bankPublicKey()(address)
  is: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  says: The signer it keeps in storage is 0xc94695817bc7b36d150a1288c6eb35360d015e1f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: At lines 129-130, verifyAndMint recovers the signer with ECDSA and requires it to equal bankPublicKey. setBankPublicKey (line 70) is onlyOwner, and the signer 0xc946\u20265e1f has no code. Neither 1271 selector is present."
  claims: "41f8373c4d848d1deb4d7cdf0f4592677b116f00010d35494c136a2a7dc05407"
related: []
---

## What happens

OraclePoF accepts a call to verifyAndMint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setBankPublicKey changes the signer.

## Evidence

- [verifyAndMint](https://etherscan.io/address/0x38100dd98c87d2cead8c0ff630f0d9f0ddd55a23#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setBankPublicKey](https://etherscan.io/address/0x38100dd98c87d2cead8c0ff630f0d9f0ddd55a23#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc946…5e1f](https://etherscan.io/address/0xc94695817bc7b36d150a1288c6eb35360d015e1f), an account without code.

## Reviewer notes

### Mechanism

verifyAndMint (contracts/OraclePoF.sol, line 111) recovers a signer on line 129 and tests it on line 130 against the signer it keeps in storage (bankPublicKey() returns 0xc94695817bc7b36d150a1288c6eb35360d015e1f). Neither isValidSignature selector is in the code, so that account is never asked. setBankPublicKey (contracts/OraclePoF.sol, line 70) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
