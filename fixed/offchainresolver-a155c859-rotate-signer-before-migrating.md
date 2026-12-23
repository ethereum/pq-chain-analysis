---
id: offchainresolver-a155c859-rotate-signer-before-migrating
format: 2
title: 'OffchainResolver: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa155c859fe3aa782fbadc911947cefcac6c35d05'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0xa155c859fe3aa782fbadc911947cefcac6c35d05#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8eb07f521391c0f55fded6de264ca7fabfffa27f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xa155c859fe3aa782fbadc911947cefcac6c35d05'
  file: contracts/OffchainResolver.sol
  line: 157
  has: address signer = recoverSigner(ethSignedMessageHash, sig);
  says: resolveCallback recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa155c859fe3aa782fbadc911947cefcac6c35d05'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa155c859fe3aa782fbadc911947cefcac6c35d05'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa155c859fe3aa782fbadc911947cefcac6c35d05'
  file: contracts/OffchainResolver.sol
  line: 160
  has: require(signers[signer], "Invalid signer");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa155c859fe3aa782fbadc911947cefcac6c35d05'
  file: contracts/OffchainResolver.sol
  line: 211
  has: function addSigner
  says: addSigner changes who may sign
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: resolveCallback ecrecovers (line 157) and requires signers[signer] (line 160), with no 1271 path; addSigner (line 211) is onlyOwner, and the owner 0x8eb0\u2026 has no code and nonce 163, so it is live."
  claims: "4896736381c774b05e87cda9a9e8d19fdf46e5222e006629bbf997b3dfdaf94a"
related: []
---

## What happens

OffchainResolver checks an ECDSA signature in resolveCallback and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addSigner changes who may sign.

## Evidence

- [resolveCallback](https://etherscan.io/address/0xa155c859fe3aa782fbadc911947cefcac6c35d05#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addSigner](https://etherscan.io/address/0xa155c859fe3aa782fbadc911947cefcac6c35d05#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

resolveCallback (contracts/OffchainResolver.sol, line 122) recovers a signer on line 157 and tests it on line 160 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addSigner (contracts/OffchainResolver.sol, line 211) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
