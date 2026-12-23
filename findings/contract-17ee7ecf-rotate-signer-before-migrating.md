---
id: contract-17ee7ecf-rotate-signer-before-migrating
format: 2
title: Session-key modules verify against keys whose accounts must stay plain
status: confirmed
severity: INFORMATIONAL
justification: Five live sessions verify against keys fixed at install; a new key needs a new module, which the account installs.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x17ee7ecf95172b882aca90d4a0c9ab95e0fa8e97"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3c35c20cd5c03dcbca1d0527164205288ca70b93#code
  proxy_of: "0x3c35c20cd5c03dcbca1d0527164205288ca70b93"
  copies: 5
  family: "0x7aede64c"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: Before a session key's account migrates, have the account install a new session module with another key and end the old session.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x3c35c20cd5c03dcbca1d0527164205288ca70b93"
  has: 60019060a0016020604051602081039080840390855afa15
  says: the implementation's code calls the ecrecover precompile in the OZ try-recover layout
  for: [what, evidence-1]
- id: module-shape
  selector: "0x3c35c20cd5c03dcbca1d0527164205288ca70b93"
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: the implementation is an ERC-4337 session-key module (ERC-7579 module types, isValidSignatureWithSender, onInstall/onUninstall)
  for: [what]
- id: session
  call: "0x17ee7ecf95172b882aca90d4a0c9ab95e0fa8e97"
  fn: isInSession()(bool)
  is: true
  says: this instance's session is live at the block, with validFrom in the past and no expiry
  for: [what, evidence-2]
- id: session-code
  code: "0x7b43417c3242a383d7e0260ec18678b6e2624032"
  is: empty
  says: this instance's session key is a plain key today, as are the other four instances' keys
  for: [justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L483
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: installer-1
  storage: '0x17ee7ecf95172b882aca90d4a0c9ab95e0fa8e97'
  slot: '0x02'
  is: '0x000000000000000000000000a3ca08efa5a37b0994b8b00d2dbc640d26c95df0'
  says: clone 0x17ee7ecf was installed by the account 0xa3ca08ef, its stored manager
  for: [notes]
- id: installer-2
  storage: '0x1beb3a72295282bb5c7b56d2d66d252402417e62'
  slot: '0x02'
  is: '0x000000000000000000000000e6c4e7cff24e85dc3889cf426b3f82b53bdeb865'
  says: clone 0x1beb3a72 was installed by the account 0xe6c4e7cf, its stored manager
  for: [notes]
- id: installer-3
  storage: '0xcb06d095df54c6506bd21a4dd78bbb113772a0d4'
  slot: '0x02'
  is: '0x000000000000000000000000c99ec009da6691587af5890995f9cff542a5ecd9'
  says: clone 0xcb06d095 was installed by the account 0xc99ec009, its stored manager
  for: [notes]
- id: installer-4
  storage: '0xce1121eb4b75069b4efb95ae209ff1cc6f2f977a'
  slot: '0x02'
  is: '0x0000000000000000000000009e23354b077222555b11202376d48d18d327f012'
  says: clone 0xce1121eb was installed by the account 0x9e23354b, its stored manager
  for: [notes]
- id: installer-5
  storage: '0xd259de9544babedfab60adfb8e5f3ae974a4310b'
  slot: '0x02'
  is: '0x000000000000000000000000d0a82949da2ab34c9d7e6d95a9945570aeff3966'
  says: clone 0xd259de95 was installed by the account 0xd0a82949, its stored manager
  for: [notes]
- id: installer-1-code
  code: '0xa3ca08efa5a37b0994b8b00d2dbc640d26c95df0'
  is: contract
  says: that account has code, an EIP-1167 clone of 0x6b32ff88
  for: [notes]
- id: installer-2-code
  code: '0xe6c4e7cff24e85dc3889cf426b3f82b53bdeb865'
  is: contract
  says: that account has code, an EIP-1167 clone of 0x6b32ff88
  for: [notes]
- id: installer-3-code
  code: '0xc99ec009da6691587af5890995f9cff542a5ecd9'
  is: contract
  says: that account has code, an EIP-1167 clone of 0x6b32ff88
  for: [notes]
- id: installer-4-code
  code: '0x9e23354b077222555b11202376d48d18d327f012'
  is: contract
  says: that account has code, an EIP-1167 clone of 0x6b32ff88
  for: [notes]
- id: installer-5-code
  code: '0xd0a82949da2ab34c9d7e6d95a9945570aeff3966'
  is: contract
  says: that account has code, an EIP-1167 clone of 0x6b32ff88
  for: [notes]
- id: key-fixed
  call: '0x17ee7ecf95172b882aca90d4a0c9ab95e0fa8e97'
  data: '0x439fab910000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf92ee8a9'
  says: initialize, the only writer of the session key, reverts InvalidInitialization once the clone is set up
  for: [justification, notes, action]
- id: validate-sel
  bytecode: '0x3c35c20cd5c03dcbca1d0527164205288ca70b93'
  has: '97003203'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: node checks: five live sessions on clones whose managers have code; initialize reverts InvalidInitialization, so each clone's key is fixed; bytecode shows reinstall moves only the window"
  claims: "62f0446be1aea57e5523dc63f7b0783a9675264f3b62279a80467b30dada40dc"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the module's validation recovers the live session key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "3d509708fd56ac3eb8dd129807ef305423e6bd8063e4cc333e2f55389b6d1fae"
related: []
---

## What happens

Five session-key module instances (EIP-1167 clones of an ERC-4337/ERC-7579 session module) each hold one live session: a subject key and a validity window, against which operations and signature checks recover. The session keys are plain keys; no vouch can be set in the bundler's validation.

## Evidence

- The [implementation](https://etherscan.io/address/0x3c35c20cd5c03dcbca1d0527164205288ca70b93#code) (4,633 bytes, shared by the five clones) carries `validateUserOp`, `isValidSignatureWithSender`, `getSession`, `subject()` and an ecrecover callsite.
- This instance reads `isInSession()` true with its subject 0x7b43417c…4032, a plain key, at block 26,590,000 ([the account](https://etherscan.io/address/0x17ee7ecf95172b882aca90d4a0c9ab95e0fa8e97)).

## Reviewer notes

### Mechanism

Each of the five 45-byte EIP-1167 clones delegatecalls the 4,633-byte session module 0x3c35c20c. Its onInstall, run once by the installing account, calls initialize: it stores the caller as the session's manager (slot 2), the subject key and the window (validFrom, validUntil). initialize can run only once, so the subject key never changes on a clone. Later calls from the manager only move the window: onInstall again or 0x541b799d set both bounds, and onUninstall or 0xed412690 set validUntil, which ends the session. validateUserOp and isValidSignatureWithSender recover a signature and require the subject within the window, so the session signs the manager account's user operations and its ERC-1271 checks. Under EIP-8151 a subject whose account takes real code stops recovering; the account then has to install a new clone with another key.

### Checks

- eth_getCode at block 26,590,000: 45 bytes on each clone (EIP-1167 to 0x3c35c20c…0b93), 4,633 bytes on the module; Sourcify and Blockscout hold no verified source.
- Each clone's manager (slot 2) is an account with code, an EIP-1167 clone of 0x6b32ff88: 0xa3ca08ef, 0xe6c4e7cf, 0xc99ec009, 0x9e23354b and 0xd0a82949, one per clone.
- All five subjects are plain-key accounts at the block; value $0 on each.
- The selector map and the write paths come from the module's bytecode.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #2006): the installing account of each clone read and the re-key path corrected (the subject is set once, at install); question closed.
- 2026-12-18: rewritten for the amended EIP-8151.
