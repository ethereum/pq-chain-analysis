---
id: claimbox-b2016b6c-rotate-signer-before-migrating
format: 2
title: 'ClaimBox: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2016b6c8da29f84c6aa8fb5dc7755957799532c'
  name: ClaimBox
  code: verified
  code_url: https://etherscan.io/address/0xb2016b6c8da29f84c6aa8fb5dc7755957799532c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x757f87fec044860191ac135362d300c06b9f6238'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb2016b6c8da29f84c6aa8fb5dc7755957799532c'
  file: contracts/v2/ClaimBox.sol
  line: 51
  has: 'require(signerAddress == ecrecover(messageDigest, v, r, s), "Socrates: Signature mismatch");'
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb2016b6c8da29f84c6aa8fb5dc7755957799532c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb2016b6c8da29f84c6aa8fb5dc7755957799532c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb2016b6c8da29f84c6aa8fb5dc7755957799532c'
  file: contracts/v2/ClaimBox.sol
  line: 67
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb2016b6c8da29f84c6aa8fb5dc7755957799532c'
  fn: signerAddress()(address)
  is: '0x8d515254817451db904da8b64ae9a1ef8f9a5aef'
  says: The signer it keeps in storage is 0x8d515254817451db904da8b64ae9a1ef8f9a5aef at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8d515254817451db904da8b64ae9a1ef8f9a5aef'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim (ClaimBox.sol:51) accepts only the stored signer via ecrecover, no 1271 path; onlyOwner setSignerAddress (l.67) rotates it; signer 0x8d51\u20265aef has no code, owner is a live account"
  claims: "99f1d8c68263d2dbbb4623d7f8e189ec5beae21744d1ec0bce630b1b30fa53e0"
related: []
---

## What happens

ClaimBox accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0xb2016b6c8da29f84c6aa8fb5dc7755957799532c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xb2016b6c8da29f84c6aa8fb5dc7755957799532c#code) changes the signer; only the owner can call it.
- The signer at the block is [0x8d51…5aef](https://etherscan.io/address/0x8d515254817451db904da8b64ae9a1ef8f9a5aef), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/v2/ClaimBox.sol, line 32) recovers a signer on line 51 and tests it on line 51 against the signer it keeps in storage (signerAddress() returns 0x8d515254817451db904da8b64ae9a1ef8f9a5aef). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/v2/ClaimBox.sol, line 67) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
