---
id: fbv01-df0a64ec-rotate-signer-before-migrating
format: 2
title: 'FBV01: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf0a64ec08b32a7f689c33777b713af3c727039f'
  name: FBV01
  code: verified
  code_url: https://etherscan.io/address/0xdf0a64ec08b32a7f689c33777b713af3c727039f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7d775ad4771cc2c6a760f9373a35e93ea149d02d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setOperator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdf0a64ec08b32a7f689c33777b713af3c727039f'
  file: contracts/ParseCctpBridge.sol
  line: 384
  has: if (l.hash.toEthSignedMessageHash().recover(signature) != operator) revert InvalidSignature();
  says: bridge recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdf0a64ec08b32a7f689c33777b713af3c727039f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdf0a64ec08b32a7f689c33777b713af3c727039f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xdf0a64ec08b32a7f689c33777b713af3c727039f'
  file: contracts/ParseCctpBridge.sol
  line: 822
  has: function setOperator
  says: setOperator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdf0a64ec08b32a7f689c33777b713af3c727039f'
  fn: operator()(address)
  is: '0xbb691877456465f36dcf8aa0d60904e81b3b045e'
  says: The signer it keeps in storage is 0xbb691877456465f36dcf8aa0d60904e81b3b045e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbb691877456465f36dcf8aa0d60904e81b3b045e'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: bridge (line 384) checks the recovered signer against the stored operator 0xbb69\u2026045e, which has no code; the bytecode has no isValidSignature; setOperator (line 822, onlyAdmin) replaces the signer"
  claims: "66f1916b8f4a156cfa428a56d64a9b279a774ca417d475c6ba18221f97a3d154"
related: []
---

## What happens

FBV01 accepts a call to bridge only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setOperator changes the signer.

## Evidence

- [bridge](https://etherscan.io/address/0xdf0a64ec08b32a7f689c33777b713af3c727039f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOperator](https://etherscan.io/address/0xdf0a64ec08b32a7f689c33777b713af3c727039f#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xbb69…045e](https://etherscan.io/address/0xbb691877456465f36dcf8aa0d60904e81b3b045e), an account without code.

## Reviewer notes

### Mechanism

bridge (contracts/ParseCctpBridge.sol, line 370) recovers a signer on line 384 and tests it on line 384 against the signer it keeps in storage (operator() returns 0xbb691877456465f36dcf8aa0d60904e81b3b045e). Neither isValidSignature selector is in the code, so that account is never asked. setOperator (contracts/ParseCctpBridge.sol, line 822) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
