---
id: contract-9f5a75f8-signed-shortcut-lost
format: 2
title: Admins whose accounts take real code can no longer grant admin by signature
status: candidate
severity: INFORMATIONAL
justification: A migrated admin loses only the signed grant; it can still add an admin by calling the contract itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f5a75f853f0b4124c77c1b65fa499c1c9640fcc'
  code: bytecode
  code_url: https://etherscan.io/address/0x9f5a75f853f0b4124c77c1b65fa499c1c9640fcc#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add admins by a direct call from any admin whose account has real code; signed grants from it stop counting.
evidence_level: bytecode
checks:
- id: sel-signed
  bytecode: '0x9f5a75f853f0b4124c77c1b65fa499c1c9640fcc'
  has: 6381aafbcb
  says: the dispatcher has the signed grant function 0x81aafbcb
  for:
  - evidence-1
  - what
- id: sel-direct
  bytecode: '0x9f5a75f853f0b4124c77c1b65fa499c1c9640fcc'
  has: 63ecc0ae32
  says: the dispatcher has the direct grant function 0xecc0ae32
  for:
  - action
- id: prefix
  bytecode: '0x9f5a75f853f0b4124c77c1b65fa499c1c9640fcc'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code builds an Ethereum Signed Message hash
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x9f5a75f853f0b4124c77c1b65fa499c1c9640fcc'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: badsig
  call: '0x9f5a75f853f0b4124c77c1b65fa499c1c9640fcc'
  data: '0x81aafbcb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a signature whose recovered signer is not an admin is refused
  for:
  - evidence-1
  - justification
  - what
- id: is-admin
  call: '0x9f5a75f853f0b4124c77c1b65fa499c1c9640fcc'
  data: '0xb7f6ce1b00000000000000000000000032d9069845c7c6abeeec91d9535e352b0b671cd6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x32d90698 is an admin
  for:
  - evidence-2
- id: admin-eoa
  code: '0x32d9069845c7c6abeeec91d9535e352b0b671cd6'
  is: empty
  says: that admin is a plain account with no code
  for:
  - evidence-2
- id: direct-ok
  call: '0x9f5a75f853f0b4124c77c1b65fa499c1c9640fcc'
  data: '0xecc0ae32000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x32d9069845c7c6abeeec91d9535e352b0b671cd6'
  is: 0x
  says: an admin adding an address by a direct call succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-no
  call: '0x9f5a75f853f0b4124c77c1b65fa499c1c9640fcc'
  data: '0xecc0ae32000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the same direct call from a non-admin reverts
  for:
  - evidence-2
  - justification
  - what
- id: born-before
  code: '0x9f5a75f853f0b4124c77c1b65fa499c1c9640fcc'
  at: 24803858
  is: empty
  says: the contract did not exist at block 24,803,858
  for:
  - evidence-2
- id: born
  code: '0x9f5a75f853f0b4124c77c1b65fa499c1c9640fcc'
  at: 24803859
  is: contract
  says: the contract exists from block 24,803,859
  for:
  - evidence-2
- id: nonce-then
  nonce: '0x32d9069845c7c6abeeec91d9535e352b0b671cd6'
  at: 24803859
  is: 12
  says: the admin's transaction count when the contract appeared
  for:
  - evidence-2
- id: nonce-now
  nonce: '0x32d9069845c7c6abeeec91d9535e352b0b671cd6'
  is: 12
  says: the admin has sent no transaction since
  for:
  - evidence-2
- id: f-code
  code: '0xa25c42c9bfe03ff82adc0e9c24744dda7fea6ba1'
  is: contract
  says: 0xa25c42c9 is a contract
  for:
  - evidence-3
- id: f-holds
  bytecode: '0xa25c42c9bfe03ff82adc0e9c24744dda7fea6ba1'
  has: 7f0000000000000000000000009f5a75f853f0b4124c77c1b65fa499c1c9640fcc
  says: its code holds this contract's address
  for:
  - evidence-3
- id: f-asks
  bytecode: '0xa25c42c9bfe03ff82adc0e9c24744dda7fea6ba1'
  has: 63b7f6ce1b90610e5433
  says: it calls the admin test 0xb7f6ce1b with its caller
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-9f5a75f8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An unverified admin list: an admin can add an admin by ECDSA signature (0x81aafbcb) or by a direct
    call (0xecc0ae32) that checks msg.sender. An admin whose account takes real code loses only the signed grant,
    so this is a lost signed shortcut: moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19).
    The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact holds on the node. The bytecode checks show a signed grant that recovers an admin's ECDSA signature beside a direct grant that checks msg.sender, which an admin with real code can still use: a lost signed shortcut (INFORMATIONAL, PQ-19). The third Evidence bullet is backed by the dependent contract's embedded address."
  claims: "a359ab840c097d54f690b55336889351d3b3a2a69e56db429cde815eec7b0113"
related: []
---

## What happens

This contract keeps a list of admins. An admin adds a new admin either by signing its address with ECDSA or by calling the contract itself. An admin whose account takes real code can no longer sign a grant; its direct call still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [The code](https://etherscan.io/address/0x9f5a75f853f0b4124c77c1b65fa499c1c9640fcc#code) recovers a grant's signer with ECDSA and refuses it with "Invalid signature" unless that signer is an admin.
- [An admin](https://etherscan.io/address/0x32d9069845c7c6abeeec91d9535e352b0b671cd6) can add an admin by a direct call; it has sent no transaction since this contract appeared.
- [Another contract](https://etherscan.io/address/0xa25c42c9bfe03ff82adc0e9c24744dda7fea6ba1#code) holds this address and asks it whether its caller is an admin.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. 0x81aafbcb(address user, bytes sig): hashes the 20 bytes of user, wraps the hash with the Ethereum Signed Message prefix, requires a 65-byte signature ("Bad signature length"), recovers the signer through the precompile with all remaining gas, requires that the signer is in the admin mapping at slot 0 ("Invalid signature"), then sets the admin flag of user in that mapping. 0xecc0ae32(address) requires that msg.sender is an admin and sets the same flag for the argument. 0xb7f6ce1b(address) reverts unless the argument is an admin and returns true otherwise. 0x21f4d192 and 0x52ddf8c8 write and read a second mapping gated on tx.origin being an admin; 0x273cbaa0 returns a stored list of five token addresses. 0x4f1ef286 (upgradeToAndCall) reverts when called at this address itself (onlyProxy check against its own immutable address), so this address cannot be upgraded. The contract at 0xa25c42c9 holds this address as an immutable and staticcalls 0xb7f6ce1b with its caller as an access check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old root issue (a key that only an upgrade can replace): the admin set grows by a direct call from any admin (0xecc0ae32), and the recovered signer is compared with that mapping, not a fixed key.
- Ruled out: an unused implementation: storage is set at this address (an admin and the token list), upgradeToAndCall reverts here, and 0xa25c42c9 calls this address directly, not through a delegatecall.
- Ruled out: a failure with nobody migrating: the recovery gets all remaining gas (GAS before STATICCALL), so the higher price breaks no fixed gas amount.
- Ruled out: an ERC-1271 path for admins with code: the code has no call to an admin other than the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
