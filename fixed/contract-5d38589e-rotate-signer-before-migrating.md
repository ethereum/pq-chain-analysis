---
id: contract-5d38589e-rotate-signer-before-migrating
format: 2
title: Claim vault stops paying if its validator account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the validator account moves to real code; the admin Safe can set a new validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d38589e9574df1abe4b85cab7a870c285cd23c3'
  code: decompiled
  code_url: code/0xc17e12a6aa3767b7079bd2a3b790cf0f3b40c7948740656ea2dd6d0b5e8be750.sol
  copies: 1
  admin: '0x6272d4a4fbbf6b5bc38737167aad899fc75da7b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1838
impact: liveness
action: Set a new validator with setValidator before the current validator's account moves to real code.
evidence_level: executed
checks:
- id: recover
  bytecode: '0x5d38589e9574df1abe4b85cab7a870c285cd23c3'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: compare
  bytecode: '0x5d38589e9574df1abe4b85cab7a870c285cd23c3'
  has: 6009549091506001600160a01b03808316911614610fbe57604051634af26915
  says: the recovered address is compared with storage slot 9 and the call reverts with 0x4af26915 when they differ
  for:
  - evidence-2
  - justification
  - what
- id: validator
  call: '0x5d38589e9574df1abe4b85cab7a870c285cd23c3'
  fn: validator()(address)
  is: '0x28dbac1aa35210046518e826af10fa93be2c6383'
  says: the stored validator key
  for:
  - action
  - what
- id: slot9
  storage: '0x5d38589e9574df1abe4b85cab7a870c285cd23c3'
  slot: '0x9'
  is: '0x00000000000000000000000028dbac1aa35210046518e826af10fa93be2c6383'
  says: slot 9 holds the validator
  for:
  - what
- id: valnonce
  nonce: '0x28dbac1aa35210046518e826af10fa93be2c6383'
  is: 0
  says: the validator account has sent no transaction
  for:
  - justification
- id: valcode
  code: '0x28dbac1aa35210046518e826af10fa93be2c6383'
  is: empty
  says: the validator account has no code today
  for:
  - justification
  - what
- id: token
  call: '0x5d38589e9574df1abe4b85cab7a870c285cd23c3'
  fn: token()(address)
  is: '0x3861ad7a4fde897c0eb5f6d27d77b5a7d29c55ae'
  says: the vault pays out this token
  for:
  - what
- id: symbol
  call: '0x3861ad7a4fde897c0eb5f6d27d77b5a7d29c55ae'
  fn: symbol()(string)
  is: VAPE
  says: the token is VAPE
  for:
  - what
- id: paused
  call: '0x5d38589e9574df1abe4b85cab7a870c285cd23c3'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - what
- id: setstore
  bytecode: '0x5d38589e9574df1abe4b85cab7a870c285cd23c3'
  has: 600980546001600160a01b038381166001600160a01b0319831681179093
  says: setValidator writes the new address into slot 9
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setadmin
  call: '0x5d38589e9574df1abe4b85cab7a870c285cd23c3'
  data: '0x1327d3d8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x6272d4a4fbbf6b5bc38737167aad899fc75da7b1'
  is: 0x
  says: the admin Safe can call setValidator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setdenied
  call: '0x5d38589e9574df1abe4b85cab7a870c285cd23c3'
  data: '0x1327d3d8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x28dbac1aa35210046518e826af10fa93be2c6383'
  reverts_with: '0x4ca88867'
  says: an account without the role cannot call setValidator
  for:
  - what
- id: adminrole
  call: '0x5d38589e9574df1abe4b85cab7a870c285cd23c3'
  fn: defaultAdmin()(address)
  is: '0x6272d4a4fbbf6b5bc38737167aad899fc75da7b1'
  says: the Safe that holds the default admin role
  for:
  - evidence-2
- id: safe
  call: '0x6272d4a4fbbf6b5bc38737167aad899fc75da7b1'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin is a live Safe with a threshold of 2
  for:
  - what
- id: replayok
  replay: '0xbc7cd222da2156c22f63867506d0bb37563ec52e94bff38c5a8f7d0d78683d92'
  run: eip8151
  ok: true
  says: the real claim succeeds under the change alone
  for:
  - evidence-1
  - what
- id: replaycode
  replay: '0xbc7cd222da2156c22f63867506d0bb37563ec52e94bff38c5a8f7d0d78683d92'
  run: eip8151_signer_code
  ok: false
  says: the same claim reverts when the validator's account has real code
  for:
  - evidence-1
  - justification
  - what
- id: replaydeleg
  replay: '0xbc7cd222da2156c22f63867506d0bb37563ec52e94bff38c5a8f7d0d78683d92'
  run: eip8151_signer_delegated
  ok: true
  says: the same claim succeeds when the validator holds an EIP-7702 delegation
  for:
  - evidence-1
  - what
- id: claimtx
  tx: '0xbc7cd222da2156c22f63867506d0bb37563ec52e94bff38c5a8f7d0d78683d92'
  to: '0x5d38589e9574df1abe4b85cab7a870c285cd23c3'
  ok: true
  says: the replayed claim is a direct call to this vault
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-5d38589e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ClaimVault (VAPE claims): claims pay only on an ECDSA signature from the stored validator 0x28db...6383
    (no code, never sent a transaction), no ERC-1271 path (unverified, bytecode; stays a candidate). The EIP-8151
    replay of a real claim succeeds and reverts only with real code at the validator. The admin Safe (2 of 3) holds
    the admin role and can setValidator, and is the withdraw operator, so nothing is locked; signatures expire within
    300 s. Re-rated LOW to INFORMATIONAL, PQ-17. whose and project left empty. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares recovery with validator slot 9; setValidator by admin Safe; validator no code; replays from the dossier not in the published record"
  claims: "19f25f5cd9055a1c7899b48af02640af0c1624951436487e67075ce343506cdd"
related: []
---

## What happens

This vault pays VAPE token claims only when the stored validator key signs them with ECDSA. If the validator's account moves to real code, claims revert until the admin Safe sets a new validator; an EIP-7702 delegation keeps working.

## Evidence

- [A real claim](https://etherscan.io/tx/0xbc7cd222da2156c22f63867506d0bb37563ec52e94bff38c5a8f7d0d78683d92) succeeds under the change but reverts when the validator's account holds real code.
- [The code](https://etherscan.io/address/0x5d38589e9574df1abe4b85cab7a870c285cd23c3#code) compares the recovered address with the stored validator, which the admin Safe can replace.

## Reviewer notes

### Mechanism

Claim (selector 0xa1ac9666, with a cumulative amount, a deadline within 300 seconds and a 65-byte signature) checks pause, deadline and the caller's last claimed amount, recovers the EIP-712 digest with the ecrecover precompile (all gas forwarded), loads storage slot 9 (the validator, read by validator()) and reverts with 0x4af26915 unless they are equal, then transfers the difference in VAPE to the caller. setValidator (0x1327d3d8) rejects the zero address and writes slot 9; it is role-gated: an eth_call from the admin Safe returns success, one from the validator reverts with AccessDenied (0x4ca88867). The admin Safe (Safe 1.5.0, 2 of 3) holds DEFAULT_ADMIN_ROLE and ADMIN_ROLE. The validator 0x28db...6383 has no code and nonce 0: it only signs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: the recovery call forwards GAS to the precompile, and the replay under the change alone succeeds.
- Ruled out: a dormant path: the vault is not paused and the replayed claim is a direct call from the claimant to this address, with no other signature on its path.
- Ruled out: copies: the dossier lists none; this address is in use (1,838 transactions in 90 days).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
