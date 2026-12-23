---
id: mateclaimcontract-7f1d686a-rotate-signer-before-migrating
format: 2
title: 'MATEClaimContract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f1d686a953790519748a18b54ec64415f8ce093'
  name: MATEClaimContract
  code: verified
  code_url: https://etherscan.io/address/0x7f1d686a953790519748a18b54ec64415f8ce093#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfcd082f508687bd8f6509df7347b69985c5bde40'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7f1d686a953790519748a18b54ec64415f8ce093'
  file: mate.sol
  line: 73
  has: address recoveredSigner = recoverSigner(hash, signature);
  says: claimTokens recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7f1d686a953790519748a18b54ec64415f8ce093'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7f1d686a953790519748a18b54ec64415f8ce093'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7f1d686a953790519748a18b54ec64415f8ce093'
  file: mate.sol
  line: 74
  has: require(recoveredSigner == signerAddress, "Invalid server signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7f1d686a953790519748a18b54ec64415f8ce093'
  file: mate.sol
  line: 45
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7f1d686a953790519748a18b54ec64415f8ce093'
  fn: signerAddress()(address)
  is: '0x51b77de6353d7a067b6976b26b74cf37205a978d'
  says: The signer it keeps in storage is 0x51b77de6353d7a067b6976b26b74cf37205a978d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x51b77de6353d7a067b6976b26b74cf37205a978d'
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
reviews: []
related: []
---

## What happens

MATEClaimContract accepts a call to claimTokens only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [claimTokens](https://etherscan.io/address/0x7f1d686a953790519748a18b54ec64415f8ce093#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0x7f1d686a953790519748a18b54ec64415f8ce093#code) changes the signer; only the owner can call it.
- The signer at the block is [0x51b7…978d](https://etherscan.io/address/0x51b77de6353d7a067b6976b26b74cf37205a978d), an account without code.

## Reviewer notes

### Mechanism

claimTokens (mate.sol, line 57) recovers a signer on line 73 and tests it on line 74 against the signer it keeps in storage (signerAddress() returns 0x51b77de6353d7a067b6976b26b74cf37205a978d). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (mate.sol, line 45) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
