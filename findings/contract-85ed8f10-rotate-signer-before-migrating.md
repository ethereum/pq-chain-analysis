---
id: contract-85ed8f10-rotate-signer-before-migrating
format: 2
title: Combat Crates mint signer must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the live admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  code: bytecode
  code_url: https://etherscan.io/address/0x85ed8f10c4889b4bc60400a0c1f796254d35003d#code
  proxy_of: '0x9c9fbc92c9c928f39ceba0bccdfd31ae47dc89fd'
  copies: 2
  family: 7a8fd443f66d3b80ed89cfe4effc5f7a
  upgradeable: 'yes'
  admin: '0x09e4b1360245fefec758376dde5ea18d53787be8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 118
impact: liveness
action: Replace the mint signer with setSigner before that key's account moves to real code, and before reopening
  the mint.
evidence_level: bytecode
checks:
- id: nft-name
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  fn: name()(string)
  is: Combat Crates
  says: the token's on-chain name is Combat Crates
  for:
  - what
- id: signer
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  fn: getSigner()(address)
  from: '0x09e4b1360245fefec758376dde5ea18d53787be8'
  is: '0x76a0308aa747d4e70cc68125ce62358b24a9bf72'
  says: the stored mint signer is 0x76a0308a
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x76a0308aa747d4e70cc68125ce62358b24a9bf72'
  is: empty
  says: the signer's account has no code today
  for:
  - what
- id: signer-nonce
  nonce: '0x76a0308aa747d4e70cc68125ce62358b24a9bf72'
  is: 0
  says: the signer key has never sent a transaction, so it is an off-chain signing key presumed live
  for:
  - justification
- id: ecdsa
  bytecode: '0x9c9fbc92c9c928f39ceba0bccdfd31ae47dc89fd'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the implementation carries OpenZeppelin''s ECDSA recovery (its ''ECDSA: invalid signature'' reason)'
  for:
  - evidence-1
  - justification
  - what
- id: mismatch
  bytecode: '0x9c9fbc92c9c928f39ceba0bccdfd31ae47dc89fd'
  has: 4d69736d617463686564207369676e6174757265
  says: the implementation reverts with 'Mismatched signature' when the recovered address is not the signer
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x9c9fbc92c9c928f39ceba0bccdfd31ae47dc89fd'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: allgas
  bytecode: '0x9c9fbc92c9c928f39ceba0bccdfd31ae47dc89fd'
  has: 019060a0016020604051602081039080840390855afa
  says: the recovery staticcall forwards all remaining gas
  for:
  - justification
- id: tx-mint
  tx: '0xca34cedcd12d46f5317f4616b186e8a25e53745cc46c73e40849e479bb6be9a4'
  to: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  ok: true
  says: a signed mint through 0x1c7a30a6 succeeded
  for:
  - evidence-2
  - what
- id: closed
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  from: '0x1a3485cde0fd2325024d82a613c6b10cbeb86f3f'
  data: '0x1c7a30a6000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041efd06b8410e3db78c20dbcefdf21b40ff3dc04f44bbbcd10fc1849f19d2d2c4064611aaca9826dba289636909339a20d80bfb0c6041c952a6a5631c12789b5681c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Minting has closed, sorry!
  says: at the block the same signed mint reverts because minting has closed
  for:
  - evidence-2
  - what
- id: deadline
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  data: '0xbeed0c0e'
  is: '0x0000000000000000000000000000000000000000000000000000000062f42a60'
  says: the signed mint's deadline is 1660168800, 2022-08-10 22:00 UTC
  for:
  - what
- id: set-deadline
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  from: '0x09e4b1360245fefec758376dde5ea18d53787be8'
  data: '0x4e85fac300000000000000000000000000000000000000000000000000000002540be3ff'
  is: 0x
  says: the admin can set a new mint deadline, which reopens the signed mint
  for:
  - what
- id: set-deadline-denied
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x4e85fac300000000000000000000000000000000000000000000000000000002540be3ff'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: setting the deadline needs DEFAULT_ADMIN_ROLE
  for:
  - what
- id: set-signer
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  from: '0x09e4b1360245fefec758376dde5ea18d53787be8'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the admin can replace the signer with setSigner
  for:
  - action
  - justification
  - what
- id: set-signer-denied
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  from: '0x000000000000000000000000000000000000dead'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: setSigner needs DEFAULT_ADMIN_ROLE
  for:
  - action
- id: admin-role
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x09e4b1360245fefec758376dde5ea18d53787be8'
  says: 0x09e4b136 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: admin-count
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: DEFAULT_ADMIN_ROLE has one member
  for:
  - what
- id: admin-live
  nonce: '0x09e4b1360245fefec758376dde5ea18d53787be8'
  min: 404
  says: the admin account has sent transactions, so it is live
  for:
  - justification
- id: not-paused
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: allow-sel
  bytecode: '0x9c9fbc92c9c928f39ceba0bccdfd31ae47dc89fd'
  has: 632675c0eb
  says: the implementation dispatches selector 0x2675c0eb, the unsigned allowance mint that takes one uint256 quantity
  for:
  - evidence-3
  - what
- id: allow-closed
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  from: '0x1a3485cde0fd2325024d82a613c6b10cbeb86f3f'
  data: '0x2675c0eb0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Minting has closed, sorry!
  says: at the block the unsigned allowance mint reverts because its window has closed
  for:
  - evidence-3
  - what
- id: allow-end
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  data: '0x654aad18'
  is: '0x0000000000000000000000000000000000000000000000000000000062f42a60'
  says: the allowance mint's window ended at 1660168800, 2022-08-10 22:00 UTC
  for:
  - what
- id: set-allow-end
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  from: '0x09e4b1360245fefec758376dde5ea18d53787be8'
  data: '0x71c4296900000000000000000000000000000000000000000000000000000002540be3ff'
  is: 0x
  says: the admin can set a new end for the allowance mint's window
  for:
  - what
- id: set-allow-start
  call: '0x85ed8f10c4889b4bc60400a0c1f796254d35003d'
  from: '0x09e4b1360245fefec758376dde5ea18d53787be8'
  data: '0xa9ad6f510000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the admin can set a new start for the allowance mint's window
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-85ed8f10, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-2: crates can also be minted without any signature via 0x2675c0eb (an on-chain allowlist
    mint, closed since 2022-08-10, reopenable by the admin); the card should say only the signed mint breaks and
    the unsigned one stays open to the team; INFORMATIONAL stays. (the card was edited after this answer)'
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, corrected by its author on the refuter''s objection: the card now names the unsigned allowance
    mint (selector 0x2675c0eb) as a second way to mint, dormant like the signed one (both windows closed 2022-08-10,
    both reopenable by the admin''s window setters 0x71c42969 and 0xa9ad6f51), and says only the signed mint stops
    if the signer''s account takes real code. Combat Crates 0x85ed8f10 mints on a signature from one stored signer,
    replaceable by the live admin with setSigner: PQ-17, INFORMATIONAL, a candidate from bytecode.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: At the block: signer 0x76a0308a has no code, ECDSA and 'Mismatched signature' in code, no 1271; both mints revert closed, and the single live admin can reset the deadline (slot 0x22f) and setSigner"
  claims: "cecfbca1d506636da55820b44440ac694bf821435f42af0b874b3e4e336cab97"
related: []
---

## What happens

This Combat Crates NFT mints with a signature from one stored signer key, checked with ECDSA, or from an on-chain allowance without one. Both mints closed on 10 August 2022; the admin can reopen them and replace the key. If the signer's account takes real code, only the signed mint stops.

## Evidence

- The [contract's code](https://etherscan.io/address/0x85ed8f10c4889b4bc60400a0c1f796254d35003d#code) recovers the mint signature with ECDSA and rejects a signer other than the stored one.
- A [signed mint](https://etherscan.io/tx/0xca34cedcd12d46f5317f4616b186e8a25e53745cc46c73e40849e479bb6be9a4) succeeded; at the block the same call reverts with "Minting has closed, sorry!".
- The [unsigned allowance mint](https://etherscan.io/address/0x85ed8f10c4889b4bc60400a0c1f796254d35003d#code) takes only a quantity; at the block it also reverts with "Minting has closed, sorry!".

## Reviewer notes

### Mechanism

The proxy runs unverified code (implementation 0x9c9fbc92). The signed mint, selector 0x1c7a30a6(uint256 amount, bytes signature), checks a deadline (view 0xbeed0c0e, 1660168800 = 2022-08-10 22:00 UTC), recovers the signature with OpenZeppelin's ECDSA (its revert strings are in the code; the recovery staticcall forwards all remaining gas) and reverts with 'Mismatched signature' unless the result equals the stored signer (getSigner, readable by the admin role: 0x76a0308a, an account with no code and nonce 0). It then takes the mint price in ApeCoin, asks the registry (0x4fc5da46, selector 0xe18bc08a, which answers true for the addresses tried) and mints. setSigner(address) and the deadline setter 0x4e85fac3(uint256) need DEFAULT_ADMIN_ROLE, held by one account, 0x09e4b136 (no code, nonce 404), which is also the owner and the proxy's upgrade admin. A second mint, 0x2675c0eb(uint256 quantity), takes no signature: it checks a window (start view 0x46ca71fe, end view 0x654aad18 = 2022-08-10 22:00 UTC) and an on-chain allowance per buyer, and takes the ApeCoin price; the admin sets its window with 0xa9ad6f51 and 0x71c42969. Read from the bytecode with a decompiler and confirmed by calls at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e is not in the implementation's code.
- Ruled out: a fixed gas amount: the recovery staticcall takes GAS, so it forwards all remaining gas.
- Ruled out: a closed-for-good path: the deadline is past, but the admin can set a new one (0x4e85fac3 succeeds from the admin at the block); the contract is not paused.
- Ruled out: a signature another party relies on later: the signature is checked in the same call that mints, so this is not a rechecked signature.
- Ruled out: a direct path for the same act: the unsigned allowance mint 0x2675c0eb(uint256) is a second way to mint, with its own window (start 0xa9ad6f51, end 0x71c42969, both settable by the admin) that also ended on 2022-08-10; it does not use the signer, so it keeps working if the signer's account takes real code. The signer key itself mints nothing, so this is not a shortcut its holder keeps.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
