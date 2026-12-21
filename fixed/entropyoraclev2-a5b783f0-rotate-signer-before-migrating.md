---
id: entropyoraclev2-a5b783f0-rotate-signer-before-migrating
format: 2
title: 'EntropyOracleV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5b783f07a30fe4b9e3f7129d91afb9434f5d226'
  name: EntropyOracleV2
  code: verified
  code_url: https://etherscan.io/address/0xa5b783f07a30fe4b9e3f7129d91afb9434f5d226#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa5b783f07a30fe4b9e3f7129d91afb9434f5d226'
  file: EntropyOracle.sol
  line: 102
  has: if (ECDSA.recover(blockDigest(blockNumber), entropy.signature) != signer) {
  says: _provideEntropy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa5b783f07a30fe4b9e3f7129d91afb9434f5d226'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa5b783f07a30fe4b9e3f7129d91afb9434f5d226'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa5b783f07a30fe4b9e3f7129d91afb9434f5d226'
  file: EntropyOracle.sol
  line: 139
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa5b783f07a30fe4b9e3f7129d91afb9434f5d226'
  fn: signer()(address)
  is: '0x6da00b939a5068699d684456247b5fa3f33541d9'
  says: The signer it keeps in storage is 0x6da00b939a5068699d684456247b5fa3f33541d9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6da00b939a5068699d684456247b5fa3f33541d9'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: ECDSA.recover vs stored signer at EntropyOracle.sol:102, no 1271 selectors, signer 0x6da0\u2026 has no code; setSigner reachable since admin 0x70c7\u2026 can grant the steering role"
  claims: "72f6c568eeec1f871fe785c32fbcd496134cf9d7b76389da08ed23204941f353"
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run clean at block 26438999: recover vs stored signer (EntropyOracle.sol:102), no 1271 selector, setSigner (:139) rotates, signer 0x6da0\u202641d9 codeless."
  claims: "c33accb57ee3f5bbeae6ebffcbe9a1d0fcc6feda8a127a671ae764efbc73a6a4"
related: []
---

## What happens

EntropyOracleV2 checks an ECDSA signature in _provideEntropy and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_provideEntropy](https://etherscan.io/address/0xa5b783f07a30fe4b9e3f7129d91afb9434f5d226#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xa5b783f07a30fe4b9e3f7129d91afb9434f5d226#code) changes the signer; only a role holder can call it.
- The signer at the block is [0x6da0…41d9](https://etherscan.io/address/0x6da00b939a5068699d684456247b5fa3f33541d9), an account without code.

## Reviewer notes

### Mechanism

_provideEntropy (EntropyOracle.sol, line 97) recovers a signer on line 102 and tests it on line 102 against the signer it keeps in storage (signer() returns 0x6da00b939a5068699d684456247b5fa3f33541d9). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (EntropyOracle.sol, line 139) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
