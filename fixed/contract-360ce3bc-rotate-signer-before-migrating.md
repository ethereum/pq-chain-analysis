---
id: contract-360ce3bc-rotate-signer-before-migrating
format: 2
title: Vault factory's signed operations stop if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x360ce3bce6f4235f72725f8a905c32c5434aecc6'
  code: bytecode
  code_url: https://etherscan.io/address/0x360ce3bce6f4235f72725f8a905c32c5434aecc6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x496624c254776700cdfb4bc93ff6b0d0b93b1c9f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 34
impact: liveness
action: Set a new signer with the admin Safe before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x360ce3bce6f4235f72725f8a905c32c5434aecc6'
  has: 60820152600092839182805260015afa15620005cd57
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x360ce3bce6f4235f72725f8a905c32c5434aecc6'
  has: 5b506006546200060f906001600160a01b03166200044d565b6001600160a01b03841614156200042956
  says: the recovered address is compared with the address in storage slot 6, and a mismatch jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x360ce3bce6f4235f72725f8a905c32c5434aecc6'
  slot: '0x6'
  is: '0x0000000000000000000000018ecd192f431d9cad7a4962f86cca1d3d98564313'
  says: slot 6 holds the signer 0x8ecd...4313 with its enabled flag set
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x8ecd192f431d9cad7a4962f86cca1d3d98564313'
  is: empty
  says: the signer has no code at the block, so its signatures count today
  for:
  - what
- id: admin
  storage: '0x360ce3bce6f4235f72725f8a905c32c5434aecc6'
  slot: '0x0'
  is: '0x000000000000000000000000496624c254776700cdfb4bc93ff6b0d0b93b1c9f'
  says: slot 0 holds the admin, a Safe
  for:
  - action
- id: safe-owners
  call: '0x496624c254776700cdfb4bc93ff6b0d0b93b1c9f'
  fn: getThreshold()(uint256)
  is: 1
  says: the admin Safe needs one owner signature, so it can act
  for:
  - action
- id: setter-admin
  call: '0x360ce3bce6f4235f72725f8a905c32c5434aecc6'
  data: '0x2a5f2f2100000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001'
  from: '0x496624c254776700cdfb4bc93ff6b0d0b93b1c9f'
  is: 0x
  says: the admin Safe can set a new enabled signer with 0x2a5f2f21
  for:
  - action
  - justification
  - what
- id: setter-other
  call: '0x360ce3bce6f4235f72725f8a905c32c5434aecc6'
  data: '0x2a5f2f2100000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x82b42900'
  says: any other caller of the signer setter is refused with Unauthorized
  for:
  - notes
- id: approve-admin
  call: '0x360ce3bce6f4235f72725f8a905c32c5434aecc6'
  data: '0xb502b09a00000000000000000000000000000000000000000000000000000000000007e40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f69cdc72f9b8c658aa4cdfd7099060b9f948ac440000000000000000000000002dec061f3a2136297afd5380dd286187480e9714000000000000000000000000f083289535052e8449d69e6dc41c0ae064d8e3f60000000000000000000000005c1a0cc6dadf4d0fb31425461df35ba80fcbc1100000000000000000000000000000000000000000000000000000000000000c9300000000000000000000000000000000000000000000000000000000000000131685140d793a04407c432bdff7d7e0df1b7991450885b45fdbaa355e9a12773100000000000000000000000000000000000076a84fef008cdabe6409d2fe638b0000000000000000000000000000000000000000000000000000000000015180000000000000000000000000000e458cb709b8271e1bf862c093fb87d8f994dd000000000000000000000000807b58a7d59b8247f73476b96c5fd81e1e292e6e000000000000000000000000000000000000000000000000000000000000001036a7bbe476a1c470dc48f877e65d2043b8b59c56dd9b11080bd14fabbc0e6bf50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ae536e9000000000000000000000000000000000000000000000000000000006ae6d5c50000000000000000000000000000000000000000000000000000000000000001'
  from: '0x496624c254776700cdfb4bc93ff6b0d0b93b1c9f'
  at: 26310820
  is: 0x
  says: the admin can approve the operation of the cited transaction without a signature, one block before it ran
  for:
  - what
- id: exec
  bytecode: '0x360ce3bce6f4235f72725f8a905c32c5434aecc6'
  has: 5b6101c08101359062000815826000526004602052604060002090565b548015620008cf57620008288262001793565b03620005d357
  says: function 0x39dcdc7e reads the hash the admin approved for the operation id and requires it to match, with
    no signature recovery
  for:
  - what
- id: txlog
  logs: '0x360ce3bce6f4235f72725f8a905c32c5434aecc6'
  topic: '0x11d851a9c239721df0f0c83e37a8edbec63042a46615982d33af25b734486d81'
  from: 26310821
  to: 26310821
  has: 8ecd192f431d9cad7a4962f86cca1d3d98564313
  says: the cited operation's event names the stored signer 0x8ecd...4313
  for:
  - evidence-2
- id: tx
  tx: '0x8c9976ff823b706f63b75b558278c7792ef8ba53b80da9748eb363c987c22a46'
  to: '0x360ce3bce6f4235f72725f8a905c32c5434aecc6'
  ok: true
  says: a signed operation through 0x25d49ad3 succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-360ce3bc, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified vault factory: signed operations run only when the signature recovers to the signer in
    slot 6 (no ERC-1271 in either selector form); the admin, a 1-of-1 Safe, can replace it (setter 0x2a5f2f21, admin
    only). PQ-17, INFORMATIONAL; a candidate on bytecode evidence, project and whose open. Kept; the refuter agreed
    on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Disassembly shows slot-6 signer compared with the recovered address, mismatch reverts at 0x5e5; signer has no code, admin Safe alone can reset it, signed op succeeded"
  claims: "ecfb64c0b9022593b6e9f8fb207174fa1012b43608671be462cfc849661136a0"
related: []
---

## What happens

This vault factory runs an operation when a stored signer key signs it with ECDSA, or when its admin approved it beforehand. If the signer's account moves to real code, signed operations fail until the admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x360ce3bce6f4235f72725f8a905c32c5434aecc6#code) compares the recovered address with the stored signer and reverts when they differ.
- A [signed operation](https://etherscan.io/tx/0x8c9976ff823b706f63b75b558278c7792ef8ba53b80da9748eb363c987c22a46) by the current signer succeeded.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Function 0x25d49ad3 checks two flags in slot 1 and that slot 6 holds an enabled, nonzero signer (0x1b4c), checks a deadline and that the operation id was not executed (mapping at slot 5), recovers the signature with the ecrecover precompile forwarding all gas (0x1d3b), and at 0x5f7 compares the recovered address with the address in slot 6, reverting on a mismatch. The signer at the block is 0x8ecd...4313 with its enabled flag set; it has no code. Function 0x2a5f2f21(address,bool) writes slot 6 and emits an event; it requires the caller to be the admin in slot 0, a 1-of-1 Safe, and an eth_call from that Safe at the block succeeds while one from another address reverts with Unauthorized. A second path needs no signature: 0xb502b09a, admin only, stores the operation's hash under its id (mapping at slot 4); 0x39dcdc7e then requires the stored hash to match, marks it executed and makes the same call to the vault (shared code at 0x50a).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile passes GAS (0x1d38).
- Ruled out: a key that is unset or already a contract: slot 6 holds 0x8ecd192f431d9cad7a4962f86cca1d3d98564313 enabled, and that address has no code.
- Ruled out: a closed path: the dossier lists 34 calls in the 90 days to the block and the cited signed operation succeeded on 2026-10-31.
- Ruled out: no copies or proxies run this code (dossier: one address in its family).

### Questions

- Which team runs this factory? The code names its version as apiomz-pixel-vault-factory-v16, but no verified source or team page ties it to a project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
