---
id: contract-3932ce57-rotate-signer-before-migrating
format: 2
title: Wallet owner must hand over ownership before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Its signatures stop counting once the owner's account has real code; the owner can hand ownership
  to another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3932ce57c6ebdd302d3e41318831d44056b216fb'
  code: bytecode
  code_url: https://etherscan.io/address/0x3932ce57c6ebdd302d3e41318831d44056b216fb#code
  copies: 8
  family: e83e04f28fc20eb75bb179ef4ba6c443
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership with transferOwnership to a key that keeps signing before moving the owner account to
  real code.
evidence_level: bytecode
checks:
- id: sel1271
  selector: '0x3932ce57c6ebdd302d3e41318831d44056b216fb'
  fn: isValidSignature(bytes,bytes)
  says: the wallet exposes the legacy ERC-1271 signature check
  for:
  - evidence-1
  - justification
  - what
- id: no1271final
  selector: '0x3932ce57c6ebdd302d3e41318831d44056b216fb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 check is absent
  for:
  - notes
- id: recover
  bytecode: '0x3932ce57c6ebdd302d3e41318831d44056b216fb'
  has: 855afa15801561083757
  says: the recovery's STATICCALL forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  call: '0x3932ce57c6ebdd302d3e41318831d44056b216fb'
  fn: isValidSignature(bytes,bytes)(bytes4)
  args:
  - '0x1234'
  - '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  reverts_with: Invalid Signature
  says: a signature that does not recover to the owner is refused with Invalid Signature
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x3932ce57c6ebdd302d3e41318831d44056b216fb'
  fn: getOwner()(address)
  is: '0x7bf37ad2e8cb9e023ab57da5fc5a6cd7e31207b5'
  says: the stored owner at the block
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: slot0
  storage: '0x3932ce57c6ebdd302d3e41318831d44056b216fb'
  slot: 0
  is: '0x00000000000000000000007bf37ad2e8cb9e023ab57da5fc5a6cd7e31207b501'
  says: slot 0 holds the owner and the initialized flag
  for:
  - notes
- id: owner-code
  code: '0x7bf37ad2e8cb9e023ab57da5fc5a6cd7e31207b5'
  is: empty
  says: the owner is an account without code
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0x7bf37ad2e8cb9e023ab57da5fc5a6cd7e31207b5'
  is: 90
  says: 'the owner key has sent 90 transactions: it is live'
  for:
  - whose
- id: sel-xfer
  selector: '0x3932ce57c6ebdd302d3e41318831d44056b216fb'
  fn: transferOwnership(address)
  says: the wallet has transferOwnership
  for:
  - action
  - evidence-2
  - what
- id: xfer-owner
  call: '0x3932ce57c6ebdd302d3e41318831d44056b216fb'
  fn: transferOwnership(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x7bf37ad2e8cb9e023ab57da5fc5a6cd7e31207b5'
  is: true
  says: a direct call from the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: xfer-other
  call: '0x3932ce57c6ebdd302d3e41318831d44056b216fb'
  fn: transferOwnership(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts: true
  says: a call from anyone else reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init
  call: '0x3932ce57c6ebdd302d3e41318831d44056b216fb'
  fn: getInitialized()(bool)
  is: true
  says: the wallet is initialized
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3932ce57, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified wallet (bytecode): isValidSignature(bytes,bytes) accepts only an ECDSA signature from
    its stored owner, a live key with no code (90 txs); the owner can replace itself with transferOwnership (others
    revert). Holds nothing. Candidate (bytecode). Project empty. PQ-17, INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified wallet (bytecode): isValidSignature(bytes,bytes) accepts only an ECDSA signature from its stored owner, a live key with no code (90 txs); the owner can replace itself with transferOwners..."
  claims: "37fd07bd462102e60c9825a06f679d4182f3c23a11449f1d7c2fe0b8a1d7caaa"
related: []
---

## What happens

This wallet accepts an ECDSA signature only when it recovers to its stored owner, an ordinary account. If the owner's account takes real code, the wallet refuses its signatures; an EIP-7702 delegation keeps working. The owner can still hand ownership to another key by a direct call.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x3932ce57c6ebdd302d3e41318831d44056b216fb#code) recovers the signer with ECDSA and reverts with "Invalid Signature" unless it is the stored owner.
- [transferOwnership](https://etherscan.io/address/0x3932ce57c6ebdd302d3e41318831d44056b216fb#code) runs when the owner calls it and reverts for any other caller.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. isValidSignature(bytes,bytes) (legacy ERC-1271, magic 0x20c13b0b) requires a signature of at least 65 bytes, recovers it with the ecrecover precompile through a STATICCALL that forwards all gas (offset 0x826), and requires the result to equal the owner kept in slot 0 (bits 8-167; bit 0 is the initialized flag), else reverts with "Invalid Signature". The owner is 0x7bf37ad2e8cb9e023ab57da5fc5a6cd7e31207b5, an account with no code and nonce 90 at the block. transferOwnership(address) requires msg.sender to be the owner and a non-zero new owner, notifies the registry (0xd7a236fb3a079f360315cc6be14f45efe654c65a, selector 0xcfcb3809) and writes the new owner into slot 0. Being a direct call, it stays open to an owner whose account already has real code. The wallet's other functions: withdrawAllFundsAsDai (owner only), executeTransaction and transferCash (registry only), initialize (once; already initialized). No guard other than the signature length and the owner comparison sits on the signed path; it is open at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the final ERC-1271 selector 0x1626ba7e is absent and the decompiled isValidSignature has no code-size branch; it compares the recovered address with the owner only.
- Ruled out: a fixed gas amount: the recovery's STATICCALL forwards GAS (offset 0x825-0x826), so nothing breaks with nobody migrating.
- Ruled out: an unused implementation: this address is initialized (getInitialized true, slot 0 bit 0 set) with its own owner and registry.
- Ruled out: a single copy: the same code (hash 0x3b1f31da…) runs at 0x940ad5782ec33e468ac377029a8931ee9be162bd, another wallet with its own owner 0x054f686702e9f1c002aac1aff7bf006a6c97ae52 and the same registry, holding about 0.075 ETH; each wallet is its own card. The study counts 8 addresses with this code; the others were not listed in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
