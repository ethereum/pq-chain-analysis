---
id: keymintgatev5-9de2f35a-rotate-signer-before-migrating
format: 2
title: 'KEYMintGateV5: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9de2f35afeb2f836025826c4d15e5692c8c1fd08'
  name: KEYMintGateV5
  code: verified
  code_url: https://etherscan.io/address/0x9de2f35afeb2f836025826c4d15e5692c8c1fd08#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfadb6308dcb6cfe4379f96a8f3bfa2bfb3ffab07'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAttestationSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9de2f35afeb2f836025826c4d15e5692c8c1fd08'
  file: project/contracts/KEYMintGateV5.sol
  line: 146
  has: require(_recover(_typedDataHash(a), signature) == attestationSigner, "bad attestation");
  says: mintWithAttestation recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9de2f35afeb2f836025826c4d15e5692c8c1fd08'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9de2f35afeb2f836025826c4d15e5692c8c1fd08'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9de2f35afeb2f836025826c4d15e5692c8c1fd08'
  file: project/contracts/KEYMintGateV5.sol
  line: 88
  has: function setAttestationSigner
  says: setAttestationSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9de2f35afeb2f836025826c4d15e5692c8c1fd08'
  fn: attestationSigner()(address)
  is: '0x38c2cee4dea35bea25839c43686bad560c7a5531'
  says: The signer it keeps in storage is 0x38c2cee4dea35bea25839c43686bad560c7a5531 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x38c2cee4dea35bea25839c43686bad560c7a5531'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 146 compares the ecrecover result with stored attestationSigner and the code has no 1271 selector; onlyOwner setAttestationSigner (line 88) replaces it; signer 0x38c2\u20265531 has no code."
  claims: "0d8300d40c048761b6903e72838f1788e8560826b3c75d398afe59bd8847d2b2"
related: []
---

## What happens

KEYMintGateV5 accepts a call to mintWithAttestation only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAttestationSigner changes the signer.

## Evidence

- [mintWithAttestation](https://etherscan.io/address/0x9de2f35afeb2f836025826c4d15e5692c8c1fd08#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAttestationSigner](https://etherscan.io/address/0x9de2f35afeb2f836025826c4d15e5692c8c1fd08#code) changes the signer; only the owner can call it.
- The signer at the block is [0x38c2…5531](https://etherscan.io/address/0x38c2cee4dea35bea25839c43686bad560c7a5531), an account without code.

## Reviewer notes

### Mechanism

mintWithAttestation (project/contracts/KEYMintGateV5.sol, line 134) recovers a signer on line 146 and tests it on line 146 against the signer it keeps in storage (attestationSigner() returns 0x38c2cee4dea35bea25839c43686bad560c7a5531). Neither isValidSignature selector is in the code, so that account is never asked. setAttestationSigner (project/contracts/KEYMintGateV5.sol, line 88) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
