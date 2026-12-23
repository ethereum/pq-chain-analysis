---
id: chat2earnprops-3d7a57a4-rotate-signer-before-migrating
format: 2
title: 'Chat2EarnProps: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d7a57a40e048d2a2f17fa86271c5c8cfb183c40'
  name: Chat2EarnProps
  code: verified
  code_url: https://etherscan.io/address/0x3d7a57a40e048d2a2f17fa86271c5c8cfb183c40#code
  copies: 1
  admin: '0x979946dc6acc7d325a092946cf223019337fc2fa'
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
  source: '0x3d7a57a40e048d2a2f17fa86271c5c8cfb183c40'
  file: Chat2EarnProps.sol
  line: 1431
  has: require(signer == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", keccak256(abi.encod
  says: buyEnergy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3d7a57a40e048d2a2f17fa86271c5c8cfb183c40'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3d7a57a40e048d2a2f17fa86271c5c8cfb183c40'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3d7a57a40e048d2a2f17fa86271c5c8cfb183c40'
  file: Chat2EarnProps.sol
  line: 1480
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3d7a57a40e048d2a2f17fa86271c5c8cfb183c40'
  fn: signer()(address)
  is: '0xb82dda08bfce8c51f1e37ebe9bc8d7d4bc0547ba'
  says: The signer it keeps in storage is 0xb82dda08bfce8c51f1e37ebe9bc8d7d4bc0547ba at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb82dda08bfce8c51f1e37ebe9bc8d7d4bc0547ba'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buyEnergy checks ecrecover against the stored signer (line 1431) with no ERC-1271 path; setSigner (line 1480) replaces it; signer 0xb82d\u202647ba has no code at the block."
  claims: "83b8900546e0e05a5ed9e9111ac66367d3f3fdb196e5c3c85f8fc37cdd436748"
related: []
---

## What happens

Chat2EarnProps accepts a call to buyEnergy only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [buyEnergy](https://etherscan.io/address/0x3d7a57a40e048d2a2f17fa86271c5c8cfb183c40#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x3d7a57a40e048d2a2f17fa86271c5c8cfb183c40#code) changes the signer.
- The signer at the block is [0xb82d…47ba](https://etherscan.io/address/0xb82dda08bfce8c51f1e37ebe9bc8d7d4bc0547ba), an account without code.

## Reviewer notes

### Mechanism

buyEnergy (Chat2EarnProps.sol, line 1425) recovers a signer on line 1431 and tests it on line 1431 against the signer it keeps in storage (signer() returns 0xb82dda08bfce8c51f1e37ebe9bc8d7d4bc0547ba). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Chat2EarnProps.sol, line 1480) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
