---
id: contract-a9215f1a-rotate-signer-before-migrating
format: 2
title: Registrations stop if the registry's authority account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the authority's account takes real code; the owner can then replace the authority.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9215f1afa5e2a5bb924f53186934b5da3459fe8'
  code: bytecode
  code_url: https://etherscan.io/address/0xa9215f1afa5e2a5bb924f53186934b5da3459fe8#code
  proxy_of: '0x47f00fd16ccfdcec08617373f524a5e68ac8a29a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the authority with setAuthority before the current authority's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x47f00fd16ccfdcec08617373f524a5e68ac8a29a'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x47f00fd16ccfdcec08617373f524a5e68ac8a29a'
  has: 5b60015490915073ffffffffffffffffffffffffffffffffffffffff808316911614610b84576040517f1934d9ab
  says: registration compares the recovered address with storage slot 1 and reverts 0x1934d9ab on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: register-other
  call: '0xa9215f1afa5e2a5bb924f53186934b5da3459fe8'
  data: '0xbaa15972000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x1934d9ab'
  says: a registration whose signature recovers to another address than the authority is refused
  for:
  - evidence-1
  - what
- id: authority
  call: '0xa9215f1afa5e2a5bb924f53186934b5da3459fe8'
  fn: authority()(address)
  is: '0xa0083f4c410f440e6b1c143ccfa66b416b4a4e0c'
  says: the stored authority at the block
  for:
  - what
- id: authority-eoa
  code: '0xa0083f4c410f440e6b1c143ccfa66b416b4a4e0c'
  is: empty
  says: the authority's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x47f00fd16ccfdcec08617373f524a5e68ac8a29a'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setauth-owner
  call: '0xa9215f1afa5e2a5bb924f53186934b5da3459fe8'
  data: '0x7a9e5e4b000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: 0x
  says: the owner can call setAuthority to install a new authority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setauth-other
  call: '0xa9215f1afa5e2a5bb924f53186934b5da3459fe8'
  data: '0x7a9e5e4b000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused as not the owner
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xa9215f1afa5e2a5bb924f53186934b5da3459fe8'
  fn: owner()(address)
  is: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-live
  nonce: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  min: 60
  says: the owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57-a9215f1a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified registry proxy: registration, the only key-writing function, recovers with ECDSA (all
    gas) and reverts unless the signer is the authority in slot 1 (0xa0083f4c, no code, never sent a transaction),
    no ERC-1271; setAuthority is owner-only (owner 0xa07ae4bd, no code, 60 transactions; eth_calls from owner and
    others behave so). Re-rated LOW to INFORMATIONAL, PQ-17; candidate, open: is the registry in use (event 0x722fe900
    logs). Lead noted, not settled: validateSignature recovers an ECDSA signature after a P-256 check, which may
    be a separate card if it checks each account''s unchangeable registered key. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode registration compares recovery with slot-1 authority, no 1271; setAuthority owner-only (eth_calls); activity left as an open question"
  claims: "48c47c6bbef7733011dff51f0cd750ca895141e8483704166f8bced4d1744465"
related: []
---

## What happens

This upgradeable registry records a key for an account only when the stored authority signs the registration with ECDSA. If the authority's account takes real code, new registrations stop; an EIP-7702 delegation keeps working. The owner can replace the authority.

## Evidence

- The [deployed code](https://etherscan.io/address/0x47f00fd16ccfdcec08617373f524a5e68ac8a29a#code) recovers the registration signer with ECDSA and reverts unless it is the stored authority.
- [setAuthority](https://etherscan.io/address/0xa9215f1afa5e2a5bb924f53186934b5da3459fe8#code) replaces the authority; only the owner, an account without code, can call it.

## Reviewer notes

### Mechanism

The proxy runs 0x47f00fd1 (EIP-1967 slot). Unverified code, read from the disassembly. Selector 0xbaa15972 (address account, address key, bytes sig) reverts 0x3a81d6fc if the account already has a key, builds an EIP-712 digest with REGISTER_TYPEHASH and the domain SmartWallet 1.0.0, recovers it with OpenZeppelin's ECDSA (precompile 0x01 at 0x1eea, all gas forwarded, s at most n/2), and compares the result with storage slot 1, authority() (0x0b2d-0x0b52); on a mismatch it reverts 0x1934d9ab, else it stores the key in the slot-0 mapping and emits 0x722fe900. setAuthority (0x7a9e5e4b, body 0x065d) is guarded by the ERC-7201 Ownable owner check at 0x0f94 (revert 0x118cdaa7) and rewrites slot 1. At the block the authority is 0xa0083f4c, an account with no code and nonce 0 (presumed live), and the owner is 0xa07ae4bd, an account with no code and nonce 60. An eth_call of setAuthority from the owner succeeds; from another address it reverts 0x118cdaa7. A registration signed by another key reverts 0x1934d9ab.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authority with code: the selector 0x1626ba7e is absent from the implementation's code.
- Ruled out: a key already moved to code: the authority 0xa0083f4c has no code at the block.
- Ruled out: a fixed gas amount: the recovery call forwards all gas (GAS STATICCALL at 0x1eea), so nothing breaks under EIP-8151 with nobody acting.
- Ruled out: a separate lead for the reader, not judged here: validateSignature (0x9b2c81d3) checks a P-256 WebAuthn signature and then an ECDSA signature whose recovered address is hashed and compared; the registry has no function that overwrites a registered key (register reverts 0x3a81d6fc), so if the compared address is the account's registered key, that key is fixed except by an upgrade.

### Questions

- Is this registry in use: how many Registered events (topic 0x722fe900a3468b058f612d295b40e41e2e8ab4873e11f7063a43a1981cd8b2c7) has 0xa9215f1afa5e2a5bb924f53186934b5da3459fe8 emitted, and which wallets call its validateSignature?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
