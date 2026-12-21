---
id: erc721pepeminterinfinite-521dd916-rotate-signer-before-migrating
format: 2
title: 'ERC721PepeMinterInfinite: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x521dd9162786cdb4dfe66e137958f194dc6770db'
  name: ERC721PepeMinterInfinite
  code: verified
  code_url: https://etherscan.io/address/0x521dd9162786cdb4dfe66e137958f194dc6770db#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4d65e3b5660e4d4c6c443aa95a389ddc3937e2d5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizedSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x521dd9162786cdb4dfe66e137958f194dc6770db'
  file: contracts/v3/ERC721PepeMinterInfinite.sol
  line: 101
  has: address signer = ecrecover(hash, v, r, s);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x521dd9162786cdb4dfe66e137958f194dc6770db'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x521dd9162786cdb4dfe66e137958f194dc6770db'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x521dd9162786cdb4dfe66e137958f194dc6770db'
  file: contracts/v3/ERC721PepeMinterInfinite.sol
  line: 102
  has: require(signer == authorizedSigningAddress, "invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x521dd9162786cdb4dfe66e137958f194dc6770db'
  file: contracts/v3/ERC721PepeMinterInfinite.sol
  line: 58
  has: function setAuthorizedSigningAddress
  says: setAuthorizedSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x521dd9162786cdb4dfe66e137958f194dc6770db'
  fn: authorizedSigningAddress()(address)
  is: '0xc1a8d67fa85cc49971b98992def84759ca416e9a'
  says: The signer it keeps in storage is 0xc1a8d67fa85cc49971b98992def84759ca416e9a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc1a8d67fa85cc49971b98992def84759ca416e9a'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint compares ecrecover (line 101) with stored authorizedSigningAddress (102), no 1271 selector; onlyOwner setAuthorizedSigningAddress (58) with live EOA owner; signer 0xc1a8\u2026 has no code."
  claims: "28cad1f83dbab1efeab66999366bb5039accb97163b76b2db4ae5617d1ed59ba"
related: []
---

## What happens

ERC721PepeMinterInfinite accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthorizedSigningAddress changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0x521dd9162786cdb4dfe66e137958f194dc6770db#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthorizedSigningAddress](https://etherscan.io/address/0x521dd9162786cdb4dfe66e137958f194dc6770db#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc1a8…6e9a](https://etherscan.io/address/0xc1a8d67fa85cc49971b98992def84759ca416e9a), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/v3/ERC721PepeMinterInfinite.sol, line 81) recovers a signer on line 101 and tests it on line 102 against the signer it keeps in storage (authorizedSigningAddress() returns 0xc1a8d67fa85cc49971b98992def84759ca416e9a). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizedSigningAddress (contracts/v3/ERC721PepeMinterInfinite.sol, line 58) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
