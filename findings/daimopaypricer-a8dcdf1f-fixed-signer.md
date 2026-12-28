---
id: daimopaypricer-a8dcdf1f-fixed-signer
format: 2
title: 'DaimoPayPricer: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, payers lose the price check and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8dcdf1f1d624d37949b54c34e9a85394c72936a'
  name: DaimoPayPricer
  code: verified
  code_url: https://etherscan.io/address/0xa8dcdf1f1d624d37949b54c34e9a85394c72936a#code
  copies: 7
  family: 312db0016986261bda8a7a4f59a5190f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1985
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/42dc589b66c6bda4b7fa877627affebf17c6c8ee/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: recover
  source: '0xa8dcdf1f1d624d37949b54c34e9a85394c72936a'
  file: src/DaimoPayPricer.sol
  line: 52
  has: address recoveredSigner = ethSignedMessageHash.recover(
  says: validatePrice recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa8dcdf1f1d624d37949b54c34e9a85394c72936a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa8dcdf1f1d624d37949b54c34e9a85394c72936a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa8dcdf1f1d624d37949b54c34e9a85394c72936a'
  file: src/DaimoPayPricer.sol
  line: 57
  has: return recoveredSigner == trustedSigner;
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xa8dcdf1f1d624d37949b54c34e9a85394c72936a'
  file: src/DaimoPayPricer.sol
  line: 25
  has: trustedSigner = _trustedSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa8dcdf1f1d624d37949b54c34e9a85394c72936a'
  fn: trustedSigner()(address)
  is: '0xe1432f86d711925d788bba98cfc006516188aa25'
  says: A signer fixed at deployment is 0xe1432f86d711925d788bba98cfc006516188aa25 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe1432f86d711925d788bba98cfc006516188aa25'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x8c78181075488be6e2fcef930934b483c7d2bfe512b84988ddcd892256d1792d'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0xa8dcdf1f1d624d37949b54c34e9a85394c72936a'
  file: 'src/DaimoPayPricer.sol'
  line: 30
  has: 'function validatePrice('
  says: 'any contract asks the pricer; the signer is never called'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payers need the key's signature and lose the price check; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "450a95ef0446e987c9fa1af4b588ade41b294b6670fed3a9ced31a920f2d5dbb"
related: []
---

## What happens

DaimoPayPricer checks an ECDSA signature in validatePrice and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Payers can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [validatePrice](https://etherscan.io/address/0xa8dcdf1f1d624d37949b54c34e9a85394c72936a#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xa8dcdf1f1d624d37949b54c34e9a85394c72936a#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0xe143…aa25](https://etherscan.io/address/0xe1432f86d711925d788bba98cfc006516188aa25), an account without code.

## Reviewer notes

### Mechanism

validatePrice (src/DaimoPayPricer.sol, line 30) recovers a signer on line 52 and tests it on line 57 against a signer fixed at deployment (trustedSigner() returns 0xe1432f86d711925d788bba98cfc006516188aa25). Neither isValidSignature selector is in the code, so that account is never asked. trustedSigner is written on line 25 of src/DaimoPayPricer.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Payers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): DepositAddressManager 0xfca14e46; anyone can send a payer's money to its refund address once the deposit address expires (refundDepositAddress, line 829). So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2026-11-18, recovering 0xe143…aa25; 1,985 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
