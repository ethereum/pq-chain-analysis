---
id: dig-cc6929ff-rotate-signer-before-migrating
format: 2
title: 'Dig: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc6929ff848eca718846e4d6c6fa169c6964d452'
  name: Dig
  code: verified
  code_url: https://etherscan.io/address/0xcc6929ff848eca718846e4d6c6fa169c6964d452#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2e54d67dc4db153d75e87fb27952f7d46f708b66'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setScoreSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcc6929ff848eca718846e4d6c6fa169c6964d452'
  file: src/Dig.sol
  line: 188
  has: require(ECDSA.recover(digest, sig) == scoreSigner, "bad signature");
  says: _applyScore recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcc6929ff848eca718846e4d6c6fa169c6964d452'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcc6929ff848eca718846e4d6c6fa169c6964d452'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcc6929ff848eca718846e4d6c6fa169c6964d452'
  file: src/Dig.sol
  line: 308
  has: function setScoreSigner
  says: setScoreSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcc6929ff848eca718846e4d6c6fa169c6964d452'
  fn: scoreSigner()(address)
  is: '0x18d0cd10f31980835e91e40aba6cef9668e63fd9'
  says: The signer it keeps in storage is 0x18d0cd10f31980835e91e40aba6cef9668e63fd9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x18d0cd10f31980835e91e40aba6cef9668e63fd9'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Dig.sol:188 compares ECDSA.recover with stored scoreSigner (0x18d0\u20263fd9, no code), there is no 1271 selector, and onlyOwner setScoreSigner (line 308) can rotate it."
  claims: "2fcd3d426d3663788dd771365fe2fe6b56a8416026a61e6900a4f9f6961b9ab9"
related: []
---

## What happens

Dig checks an ECDSA signature in _applyScore and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setScoreSigner changes the signer.

## Evidence

- [_applyScore](https://etherscan.io/address/0xcc6929ff848eca718846e4d6c6fa169c6964d452#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setScoreSigner](https://etherscan.io/address/0xcc6929ff848eca718846e4d6c6fa169c6964d452#code) changes the signer; only the owner can call it.
- The signer at the block is [0x18d0…3fd9](https://etherscan.io/address/0x18d0cd10f31980835e91e40aba6cef9668e63fd9), an account without code.

## Reviewer notes

### Mechanism

_applyScore (src/Dig.sol, line 183) recovers a signer on line 188 and tests it on line 188 against the signer it keeps in storage (scoreSigner() returns 0x18d0cd10f31980835e91e40aba6cef9668e63fd9). Neither isValidSignature selector is in the code, so that account is never asked. setScoreSigner (src/Dig.sol, line 308) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
