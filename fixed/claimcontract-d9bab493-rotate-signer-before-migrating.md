---
id: claimcontract-d9bab493-rotate-signer-before-migrating
format: 2
title: 'ClaimContract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9bab4934e95dfe87f97c7e85c82b27eba8919b2'
  name: ClaimContract
  code: verified
  code_url: https://etherscan.io/address/0xd9bab4934e95dfe87f97c7e85c82b27eba8919b2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd9bab4934e95dfe87f97c7e85c82b27eba8919b2'
  file: ClaimContract.sol
  line: 101
  has: address recovered = ecrecover(digest, v, r, s);
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd9bab4934e95dfe87f97c7e85c82b27eba8919b2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd9bab4934e95dfe87f97c7e85c82b27eba8919b2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd9bab4934e95dfe87f97c7e85c82b27eba8919b2'
  file: ClaimContract.sol
  line: 102
  has: return recovered != address(0) && recovered == authorizedSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd9bab4934e95dfe87f97c7e85c82b27eba8919b2'
  file: ClaimContract.sol
  line: 109
  has: function setAuthorizedSigner
  says: setAuthorizedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd9bab4934e95dfe87f97c7e85c82b27eba8919b2'
  fn: authorizedSigner()(address)
  is: '0x90a590335ebd2b447d693103b495513a0a38a622'
  says: The signer it keeps in storage is 0x90a590335ebd2b447d693103b495513a0a38a622 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x90a590335ebd2b447d693103b495513a0a38a622'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Settled by the source and the snapshot: ecrecover on line 101 must match the stored authorizedSigner on line 102, setAuthorizedSigner on line 109 can replace it, and the signer has no code."
  claims: "284ba9b95c64b759d1d824ee2e9ad776d04a5dfb567b96427f9c2ffcb6fdbc11"
related: []
---

## What happens

ClaimContract checks an ECDSA signature in _verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthorizedSigner changes the signer.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xd9bab4934e95dfe87f97c7e85c82b27eba8919b2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthorizedSigner](https://etherscan.io/address/0xd9bab4934e95dfe87f97c7e85c82b27eba8919b2#code) changes the signer.
- The signer at the block is [0x90a5…a622](https://etherscan.io/address/0x90a590335ebd2b447d693103b495513a0a38a622), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (ClaimContract.sol, line 90) recovers a signer on line 101 and tests it on line 102 against the signer it keeps in storage (authorizedSigner() returns 0x90a590335ebd2b447d693103b495513a0a38a622). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizedSigner (ClaimContract.sol, line 109) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
