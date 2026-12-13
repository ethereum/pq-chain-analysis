---
id: contract-4b7fcffb-rotate-signer-before-migrating
format: 2
title: A future minter must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the minter's account moves to real code; the admin can then set a new minter.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d'
  code: bytecode
  code_url: https://etherscan.io/address/0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d#code
  copies: 4
  family: 4c4680a23035bb2a53e0ecdfe356da78
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the minter with setMinter before that minter's account takes real code; an EIP-7702 delegation keeps
  working.
evidence_level: bytecode
checks:
- id: minter-slot
  storage: '0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d'
  slot: 2
  is: 0
  says: the minter slot, the only address a recovered signer is compared with, is zero
  for:
  - what
- id: minter-call
  call: '0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d'
  fn: getMinter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: getMinter returns the zero address
  for:
  - what
- id: admin-slot
  storage: '0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d'
  slot: 1
  is: 0
  says: 'the admin slot is zero: no admin exists'
  for:
  - what
- id: minter-compare
  bytecode: '0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d'
  has: 6002549091506001600160a01b038083169116146108b157
  says: the recovered address is compared with slot 2 (the minter); a mismatch reverts
  for:
  - evidence-1
  - justification
  - what
- id: setminter-guard
  bytecode: '0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d'
  has: 6001546001600160a01b03163314612927
  says: setMinter requires the caller to equal the admin in slot 1
  for:
  - action
  - justification
  - what
- id: setminter-store
  bytecode: '0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d'
  has: 5b600280546001600160a01b0319166001600160a01b0392909216919091
  says: after the admin check, setMinter writes the new minter into slot 2
  for:
  - action
  - justification
  - what
- id: setminter-reverts
  call: '0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d'
  fn: setMinter(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: invalid sender for changing
  says: setMinter reverts for a caller other than the admin
  for:
  - notes
- id: init-open
  bytecode: '0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d'
  has: 6001546001600160a01b0316156128a257
  says: init proceeds only while the admin slot is zero
  for:
  - evidence-1
  - what
- id: init-sets-admin
  bytecode: '0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d'
  has: 6001600160a01b03191633179055
  says: init stores the caller as the admin
  for:
  - evidence-1
  - what
- id: init-call
  call: '0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d'
  data: '0xf9fbdb9e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: init("x") from an arbitrary address succeeds at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d'
  is: 0
  says: the address holds no ETH
  for:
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
- who: r-4b7fcffb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the path is dormant, not closed: init is callable by anyone while the admin is unset,
    makes the caller admin, and setMinter then sets the minter whose ECDSA signature withdrawToken accepts.; reopened:
    keep the row as an INFORMATIONAL rotate-signer notice that states the contract was never initialized (no admin,
    no minter, holds nothing) and that whoever initializes it must rotate the minter before that account takes code.
    (the card was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified standalone contract, not initialized: admin and minter are zero and it holds nothing,
    but anyone can call init, become admin and set the minter whose ECDSA signature withdrawToken checks. INFORMATIONAL
    PQ-17 notice: whoever initializes it must rotate the minter before that account takes real code. The author
    first proposed a removal; the refuter showed the path is dormant, not closed for good (AGENTS.md rule 7), and
    the reader agreed. Unlike an implementation behind a proxy, this address is used on its own.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the recovered address with slot 2 (0x0860) and setMinter writes slot 2 behind the slot-1 admin check; slots 1-2 are zero and init from any caller succeeds"
  claims: "cc35c875261ae4ca1fa8bdf1cf352d58f49a85ca42ce5cc8bfe02c4476e32f5f"
related: []
---

## What happens

This bridge pays a withdrawal only when it carries an ECDSA signature from one stored minter key. It is not initialized and holds nothing: no admin, no minter, no ETH. Anyone can initialize it and become admin, who sets the minter; a minter whose account takes real code is then refused.

## Evidence

- The [bytecode](https://etherscan.io/address/0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d#code) compares the recovered signer with the stored minter, and init makes its first caller the admin.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. withdrawToken (body from 0x071b) hashes its arguments with the chain id, rejects a hash already used ('already done'), recovers the signer (helper at 0x2cd2: s range check, then a STATICCALL to the ecrecover precompile with all remaining gas) and at 0x0860 compares it with storage slot 2, the minter that getMinter returns; a mismatch reverts 'invalid minter'. setMinter (0x28cd) and changeAdmin (0x1f4d) require caller == slot 1, the admin, and revert 'invalid sender for changing'; setMinter then writes slot 2 (0x2927). init(string) (0x2858) reverts 'already inited' when slot 1 is set; otherwise it stores the caller as admin and the lowercased string in slot 0. At block 26,438,999 slots 0, 1 and 2 are zero, so the signed path is dormant: whoever calls init can set a minter and open it.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: Closed for good: init succeeds for any caller at the block (eth_call from an arbitrary address returns without revert), and the admin it creates can call setMinter, so the path can be reopened.
- Ruled out: A live key holder today: the minter and the admin are both zero, and setMinter from an arbitrary address reverts with 'invalid sender for changing'.
- Ruled out: An ERC-1271 path for a minter with code: the only comparison of the recovered address is the equality with slot 2 at 0x0860.
- Ruled out: A fixed gas amount for the recovery: the precompile call passes GAS, not a constant.
- Ruled out: A state-override simulation of init followed by setMinter: the check format re-runs plain eth_calls only, so the setMinter step after init is backed by its bytecode (guard on slot 1, write to slot 2).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
