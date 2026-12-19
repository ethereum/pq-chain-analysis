---
id: contract-e57019fd-rotate-signer-before-migrating
format: 2
title: Attester key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The attester already holds an EIP-7702 delegation, which keeps working; the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe57019fdf5d90a281996fe71fc68636af5d16126'
  code: bytecode
  code_url: https://etherscan.io/address/0xe57019fdf5d90a281996fe71fc68636af5d16126#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the attester with setCreatorCoreAttester before its account takes real code (the owner holds both
  roles).
evidence_level: bytecode
checks:
- id: attester
  call: '0xe57019fdf5d90a281996fe71fc68636af5d16126'
  fn: creatorCoreAttester()(address)
  is: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  says: the stored attester is 0x0f94325d...
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xe57019fdf5d90a281996fe71fc68636af5d16126'
  fn: owner()(address)
  is: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  says: the owner is the same address
  for:
  - action
  - justification
  - what
- id: delegation
  code: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner and attester account holds an EIP-7702 delegation, not real code
  for:
  - justification
  - what
- id: setter-selector
  selector: '0xe57019fdf5d90a281996fe71fc68636af5d16126'
  fn: setCreatorCoreAttester(address)
  says: the selector of setCreatorCoreAttester(address) is in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-guard
  bytecode: '0xe57019fdf5d90a281996fe71fc68636af5d16126'
  has: 5b610487610f23565b
  says: the setter body first runs the guard at 0xf23
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xe57019fdf5d90a281996fe71fc68636af5d16126'
  has: 60015afa15
  says: a staticcall to precompile 1 (ecrecover) is in the code
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Attester key must be rotated before its account takes real code. The contract stores a creator attester
    key and its owner is the same address. Its code calls the ecrecover precompile. The owner can replace the attester;
    that account already holds an EIP-7702 delegation. Replace the attester with setCreatorCoreAttester before its
    account takes real code (the owner holds both INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter
    unsure, objections kept as the reader''s notes, none a failing part: what-1/what-2: the card never says what
    the attester signature authorises, so a reader cannot tell what stops working or who is hurt; direct-path: an
    unsigned sibling (selector 0xf45f16fc) reaches the same create routine behind the same gates; what the signature
    adds could not be read without source or ABI, so the card''s liveness impact is unconfirmed.'
related: []
---

## What happens

The contract stores a creator attester key and its owner is the same address. Its code calls the ecrecover precompile. The owner can replace the attester; that account already holds an EIP-7702 delegation.

## Evidence

- [Unverified bytecode](https://etherscan.io/address/0xe57019fdf5d90a281996fe71fc68636af5d16126#code): the owner-only setter and the ecrecover call.

## Reviewer notes

### Mechanism

No verified source. Bytecode: selector 0x90ce507e (setCreatorCoreAttester(address)) runs the owner guard (slot 0 must equal the caller) and then rewrites slot 2; creatorCoreAttester() reads slot 2 and owner() reads slot 0, both 0x0f94...b58f at the block. A large function hashes a typed message, applies an Ethereum Signed Message prefix, recovers with the precompile (inlined tryRecover) and ends in an equality of the recovered address with a stack value that was loaded from slot 2 (bytecode offsets 0x10f9 to 0x1229). No ERC-1271 selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: an unused address: the owner sent the one call of the last 90 days, tx 0x195b2a10da95002ce38b27fc72caaf0872c48d1c04b46e0132a9070bb8a08c23 at block 25815663; it carries no signature argument, so it is not shown to recover.
- Ruled out: no recovery shows in the study's trace window (scan.window is empty), so use of the signed path is not shown.

### Questions

- No verified source: which function recovers the signature, and is the recovered address compared with the attester in slot 2 (offsets 0x10f9 to 0x1229 suggest so)? A decompilation or verified source would settle it.
- Does the owner's own account (0x0f94, a delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b) hold the attester key, as owner and attester are one address? Whether the key is the holder's own is not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
