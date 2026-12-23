---
id: battlepassredeemer-f9bb110d-rotate-signer-before-migrating
format: 2
title: 'BattlepassRedeemer: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9bb110d875dd129787f87759a5efc7ee76b3d70'
  name: BattlepassRedeemer
  code: verified
  code_url: https://etherscan.io/address/0xf9bb110d875dd129787f87759a5efc7ee76b3d70#code
  copies: 1
  upgradeable: 'no'
  admin: '0x02f086dbc384d69b3041bc738f0a8af5e49da181'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setTrustedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf9bb110d875dd129787f87759a5efc7ee76b3d70'
  file: contracts/battlepass/BattlePassRedeemer.sol
  line: 167
  has: return ECDSA.recover(digest, _signature) == trustedSigner;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf9bb110d875dd129787f87759a5efc7ee76b3d70'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf9bb110d875dd129787f87759a5efc7ee76b3d70'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf9bb110d875dd129787f87759a5efc7ee76b3d70'
  file: contracts/battlepass/BattlePassRedeemer.sol
  line: 74
  has: function setTrustedSigner
  says: setTrustedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf9bb110d875dd129787f87759a5efc7ee76b3d70'
  fn: trustedSigner()(address)
  is: '0xdb38fcc65eb2c42a0b43df36c2f1bb6ee707a751'
  says: The signer it keeps in storage is 0xdb38fcc65eb2c42a0b43df36c2f1bb6ee707a751 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdb38fcc65eb2c42a0b43df36c2f1bb6ee707a751'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (line 167) compares ECDSA.recover with the stored trustedSigner 0xdb38\u2026a751, which has no code; the owner-only setTrustedSigner (line 74) replaces it; no ERC-1271 path exists."
  claims: "712bc3845a33c0bff8a4d906c0557504ccb8f0376038df03b7df8d4e43831d86"
related: []
---

## What happens

BattlepassRedeemer checks an ECDSA signature in _verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setTrustedSigner changes the signer.

## Evidence

- [_verify](https://etherscan.io/address/0xf9bb110d875dd129787f87759a5efc7ee76b3d70#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0xf9bb110d875dd129787f87759a5efc7ee76b3d70#code) changes the signer; only the owner can call it.
- The signer at the block is [0xdb38…a751](https://etherscan.io/address/0xdb38fcc65eb2c42a0b43df36c2f1bb6ee707a751), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/battlepass/BattlePassRedeemer.sol, line 147) recovers a signer on line 167 and tests it on line 167 against the signer it keeps in storage (trustedSigner() returns 0xdb38fcc65eb2c42a0b43df36c2f1bb6ee707a751). Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (contracts/battlepass/BattlePassRedeemer.sol, line 74) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
