---
id: geneticpass-1bc2f28f-fixed-signer
format: 2
title: 'GeneticPass: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bc2f28fb7e3be8b5905541a90e4312a9976ace1'
  name: GeneticPass
  code: verified
  code_url: https://etherscan.io/address/0x1bc2f28fb7e3be8b5905541a90e4312a9976ace1#code
  copies: 3
  family: b5910268017c54a5b3ad4ea642958ff8
  upgradeable: 'no'
  admin: '0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x1bc2f28fb7e3be8b5905541a90e4312a9976ace1'
  file: contracts/GeneticChain721.sol
  line: 141
  has: return msgHash.recover(signature) == _signer;
  says: validateSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1bc2f28fb7e3be8b5905541a90e4312a9976ace1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1bc2f28fb7e3be8b5905541a90e4312a9976ace1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x1bc2f28fb7e3be8b5905541a90e4312a9976ace1'
  file: contracts/GeneticChain721.sol
  line: 96
  has: _signer               = signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xab7e91eeba981e11236b1b034a1efa37ca576090'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x1bc2f28fb7e3be8b5905541a90e4312a9976ace1'
  file: '/contracts/GeneticChain721.sol'
  line: 200
  has: 'require(validateHash(msgHash, msg.sender, allocation, count, nonce), "invalid hash");'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "bab36a2dfdff5c3e507680da7e2d09c0bf932a77c74c10ab37bce8dc913d9851"
related: []
---

## What happens

GeneticPass checks an ECDSA signature in validateSigner and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [validateSigner](https://etherscan.io/address/0x1bc2f28fb7e3be8b5905541a90e4312a9976ace1#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x1bc2f28fb7e3be8b5905541a90e4312a9976ace1#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0xab7e…6090](https://etherscan.io/address/0xab7e91eeba981e11236b1b034a1efa37ca576090), an account without code.

## Reviewer notes

### Mechanism

validateSigner (contracts/GeneticChain721.sol, line 136) recovers a signer on line 141 and tests it on line 141 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signer is written on line 96 of contracts/GeneticChain721.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2022-02-02, recovering 0xab7e…6090; 3 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
