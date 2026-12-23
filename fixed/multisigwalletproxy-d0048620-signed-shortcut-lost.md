---
id: multisigwalletproxy-d0048620-signed-shortcut-lost
format: 2
title: 'Multisig wallet: owners keep an on-chain path if their account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: An owner whose account takes real code loses only the signature path; it can still confirm by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd00486207705f54f4bac843769d0f6d12a4bf9d4'
  name: MultiSigWalletProxy
  code: verified
  code_url: https://etherscan.io/address/0xd00486207705f54f4bac843769d0f6d12a4bf9d4#code
  copies: 32
  family: ac6dda8cbb1f6e19498534e48949fcd8
value:
  usd: 197517
  basis: held
activity: {}
impact: liveness
action: Before an owner's account moves to real code, plan to confirm transactions with submitTransaction and confirmTransaction
  from that account.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd00486207705f54f4bac843769d0f6d12a4bf9d4'
  file: MultiSigWalletImplementation.sol
  line: 485
  has: address currentOwner = ecrecover(digest, v, r, s);
  says: batchSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd00486207705f54f4bac843769d0f6d12a4bf9d4'
  file: MultiSigWalletImplementation.sol
  line: 488
  has: isOwner[currentOwner] && signer == currentOwner
  says: the recovered address must be a listed owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xd00486207705f54f4bac843769d0f6d12a4bf9d4'
  file: MultiSigWalletImplementation.sol
  lines:
  - 227
  - 232
  has: ownerExists(msg.sender)
  says: confirmTransaction accepts a listed owner calling directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xd00486207705f54f4bac843769d0f6d12a4bf9d4'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the proxy code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd00486207705f54f4bac843769d0f6d12a4bf9d4'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the proxy code
  for:
  - evidence-1
  - what
- id: owner-listed
  call: '0xd00486207705f54f4bac843769d0f6d12a4bf9d4'
  fn: isOwner(address)(bool)
  args:
  - '0x3b5e729537a607480f64e97658e678df03aab4be'
  is: 'true'
  says: the address is a listed owner here
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x3b5e729537a607480f64e97658e678df03aab4be'
  is: empty
  says: that owner has no code
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: batchSignature uses ecrecover and a listed-owner check (line 485/488); confirmTransaction (line 227) lets a listed owner confirm directly; no ERC-1271 in code."
  claims: "246b08bc73c7d902c540588fd4a560fdce175a2b6fb7ca4a78db403596883ce0"
related: []
---

## What happens

This multisig wallet runs a transaction when owners' ECDSA signatures are sent to batchSignature. An owner whose account takes real code stops counting there; an EIP-7702 delegation keeps working. That owner can still confirm by calling confirmTransaction itself.

## Evidence

- [batchSignature](https://etherscan.io/address/0xd00486207705f54f4bac843769d0f6d12a4bf9d4#code) recovers each signature with ECDSA and accepts only a listed owner; it never asks that account.
- [confirmTransaction](https://etherscan.io/address/0xd00486207705f54f4bac843769d0f6d12a4bf9d4#code) accepts any listed owner calling it directly.
- Owner [0x3b5e…b4be](https://etherscan.io/address/0x3b5e729537a607480f64e97658e678df03aab4be) is listed here and has no code.

## Reviewer notes

### Mechanism

batchSignature (MultiSigWalletImplementation.sol, line 464) recovers each signature with ecrecover (line 485) and requires the result to be a listed owner (line 488); no ERC-1271 selector is in the code. Under EIP-8151 an owner with real code no longer recovers. confirmTransaction (line 227) only needs msg.sender to be a listed owner, so that owner can submitTransaction/confirmTransaction from its own account.

### Checks

- Header facts: this address alone, at block 26,438,999; 32 addresses run this code.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: Parent card's pattern PQ-17: this code has the direct owner path, so PQ-19 applies (patterns.md step 3). Same code and implementation as the parent; this wallet's owners are its own.
- Ruled out: Use of the wallet: not read; it holds ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
