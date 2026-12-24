---
id: crossl2proverv2-95cceae7-fixed-signer
format: 2
title: 'CrossL2ProverV2: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, message receivers lose the proof and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  name: CrossL2ProverV2
  code: verified
  code_url: https://etherscan.io/address/0x95cceae71605c5d97a0ac0ea13013b058729d075#code
  copies: 2
  family: eec603a312c7d7fcc50f0a9ff0e128c3
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18802
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  file: CrossL2ProverV2.sol
  line: 1238
  has: ECDSA.recover(
  says: _verifySequencerSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  file: CrossL2ProverV2.sol
  line: 1241
  has: ) != SEQUENCER
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  file: CrossL2ProverV2.sol
  line: 1226
  has: SEQUENCER = sequencer_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  fn: SEQUENCER()(address)
  is: '0x4632e987c6f31d6351e39324dec6f1404af56209'
  says: A signer fixed at deployment is 0x4632e987c6f31d6351e39324dec6f1404af56209 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4632e987c6f31d6351e39324dec6f1404af56209'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0xc7dfc994d518d3d2183b7f1ea6da862450276d941b2c34495889d792d1177da6'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  file: 'CrossL2ProverV2.sol'
  line: 1463
  has: 'function validateEvent(bytes calldata proof)'
  says: 'any contract asks the prover; the sequencer is never called'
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
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: message receivers need the key's signature and lose the proof; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "4aac1a2c857ccf5517af4c9d15114ce765b867e9c2103e38ce5df92dba703dd5"
related: []
---

## What happens

CrossL2ProverV2 checks an ECDSA signature in _verifySequencerSignature and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. The verified source has no function that replaces the signer. Message receivers can't make the key vouch.

## Evidence

- [_verifySequencerSignature](https://etherscan.io/address/0x95cceae71605c5d97a0ac0ea13013b058729d075#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x95cceae71605c5d97a0ac0ea13013b058729d075#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x4632…6209](https://etherscan.io/address/0x4632e987c6f31d6351e39324dec6f1404af56209), an account without code.

## Reviewer notes

### Mechanism

_verifySequencerSignature (CrossL2ProverV2.sol, line 1233) recovers a signer on line 1238 and tests it on line 1241 against a signer fixed at deployment (SEQUENCER() returns 0x4632e987c6f31d6351e39324dec6f1404af56209). Neither isValidSignature selector is in the code, so that account is never asked. SEQUENCER is written on line 1226 of CrossL2ProverV2.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Message receivers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2026-11-18, recovering 0x4632…6209; 18,802 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
