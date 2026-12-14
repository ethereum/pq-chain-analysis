---
id: contract-9f81a7fc-entry-by-own-signature-only
format: 2
title: Accounts that move to real code can no longer register an owner key here
status: candidate
severity: INFORMATIONAL
justification: Works until an account moves to real code before registering; it then cannot name an owner key here.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2'
  code: bytecode
  code_url: https://etherscan.io/address/0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell users to register an owner key here before moving their account to real code; this code has no ERC-1271
  path.
evidence_level: bytecode
checks:
- id: selreg
  selector: '0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2'
  fn: registerKey(address,address,uint256,bytes)
  says: the contract has registerKey
  for:
  - evidence-1
  - what
- id: reg
  bytecode: '0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2'
  has: 5b6001600160a01b0384161580611a8e5750846001600160a01b0316611a82611a7b878787610a38565b8484613326565b6001600160a01b031614155b
  says: registerKey reverts unless the ECDSA recovery of the registration digest equals the account; no ERC-1271
    branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: store
  bytecode: '0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2'
  has: 5b6001600160a01b038581165f818152602081815260409182902080546001600160a01b
  says: after the check, registerKey writes the key into the account's owner slot (mapping at slot 0)
  for:
  - evidence-1
  - justification
  - what
- id: helper
  bytecode: '0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2'
  has: 01600160a01b03163b1115612876575f5f886001600160a01b0316631626ba7e
  says: the signed functions for stored keys ask a signer with code through ERC-1271 isValidSignature instead of
    ECDSA
  for:
  - action
  - what
- id: xfer
  bytecode: '0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2'
  has: 5b6001600160a01b038281165f9081526020819052604090205483911633141580611b46575033155b15611b6457
  says: transferOwnership requires the caller to be the account's stored owner
  for:
  - what
- id: imp
  bytecode: '0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2'
  has: 5b5f7f0000000000000000000000009bf2cf95391ae3dd1b6210d199231a58aeadc45d6001600160a01b03161561216057604051630a57ebcf60e11b81526001600160a01b0383811660048301527f0000000000000000000000009bf2cf95391ae3dd1b6210d199231a58aeadc45d16906314afd79e90602401602060405180830381865afa
  says: importKey reads ownerOf(account) from the previous registry 0x9bf2cf95...
  for:
  - evidence-2
  - what
- id: previous
  call: '0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2'
  fn: previous()(address)
  is: '0x9bf2cF95391aE3dd1b6210d199231a58Aeadc45D'
  says: the previous registry is 0x9bf2cf95...
  for:
  - evidence-2
  - what
- id: prevreg
  bytecode: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  has: 5b6001600160a01b038416158061130f5750846001600160a01b03166113036112fc8787876105e7565b84846121d3565b6001600160a01b031614155b
  says: the previous registry's registerKey has the same recovered-equals-account check
  for:
  - notes
- id: owner
  call: '0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2'
  fn: ownerOf(address)(address)
  args:
  - '0x73bcd117f3daa9619721d4de99964cb62366e9bb'
  is: '0xB3A51B9f305df157F94e7d904D3F7d491BE4f538'
  says: an account in use has an owner key set here
  for:
  - evidence-3
  - what
- id: txcfg
  tx: '0x6cc24d7d487fa1e578d2095d749d4b1feee4a3c79caf374c151e992afd7ee7c7'
  to: '0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2'
  ok: true
  says: a signed settings change (0x51b18abd) for account 0x73bcd117 succeeded at block 26,226,658
  for:
  - evidence-3
- id: ecgas
  bytecode: '0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to precompile 0x01 forwards all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9f81a7fc, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified key registry (bytecode): registerKey stores an account''s first owner key only when a
    65-byte ECDSA signature recovers to the account itself, no code-size or ERC-1271 branch; importKey copies a
    key from the previous registry, which also needed that signature. Stored owner and signer keys with code are
    asked through ERC-1271, so the old stored-signer issue does not apply. Moved to entry-by-own-signature-only:
    PQ-21, INFORMATIONAL. Refuter agreed on every part. My correction: the action asked the team to accept ERC-1271
    in registerKey, but this code is not upgradeable; it now tells users to register before moving to real code.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: registerKey reverts unless the all-gas ECDSA recovery equals the account, no ERC-1271 branch; importKey reads the previous registry, whose registerKey has the same check; a signed change succeeded"
  claims: "faff2337baa1029d7b40a87353dc1529c5d62d2796c826affd2ed8067790de72"
related: []
---

## What happens

This registry lets an account name an owner key that then manages the account's settings here. The first key needs the account's own ECDSA signature, so an account with real code cannot register; an EIP-7702 delegation still can. A key set in the previous registry can still be imported.

## Evidence

- [registerKey](https://etherscan.io/address/0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2#code) stores a key only when the signature recovers to the account itself; it has no ERC-1271 path.
- [importKey](https://etherscan.io/address/0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2#code) copies the key an account set in the previous registry, when none is set here.
- [An owner key signed a settings change here](https://etherscan.io/tx/0x6cc24d7d487fa1e578d2095d749d4b1feee4a3c79caf374c151e992afd7ee7c7), so the registry is in use.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. registerKey (0x67001bf7) dispatches straight to the routine at pc 0x1a1a: it reverts if the account already has an owner, or if the key is zero or the ECDSA recovery (routine at 0x3326, which calls precompile 0x01 with all remaining gas at 0x3413) of registrationDigest(account, key, deadline) is not the account; it then writes owner[account] = key (mapping at slot 0) and logs. There is no caller branch and no code-size branch on this path. importKey (0xec472aed, pc 0x206b) lets anyone copy previous().ownerOf(account) when no owner is set here. Every other signed function (approveBySig, approveManyBySig, signerApproveBySig, resignBySig, freezeBySig, the configure call 0x51b18abd) checks the stored owner or signer through one helper: if the expected signer has code (EXTCODESIZE > 0) it calls isValidSignature (0x1626ba7e) on it, otherwise it recovers with ECDSA (pc 0x2780-0x28ac). transferOwnership and 0x63f76f3b require msg.sender to be the stored owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's claim (a stored, replaceable key that stops working once its holder moves to real code): stored owner and signer keys go through a code-size branch that asks an account with code through ERC-1271 (0x1626ba7e) and never calls ecrecover for it, so EIP-8151 changes nothing on those paths.
- Ruled out: a fixed gas amount: the only call to precompile 0x01 forwards all remaining gas (GAS STATICCALL at pc 0x3412).
- Ruled out: a direct path to the first key: registerKey has no msg.sender branch; transferOwnership and 0x63f76f3b need an owner already set; importKey works only for accounts with a key in the previous registry 0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d, whose own registerKey has the same ECDSA-only shape (bytes checked).
- Ruled out: the recoveries in the dossier (0x92d14ea9..., 0xb3a51b9f...) are stored signer and owner keys checked through the helper, not registrations.

### Questions

- The code is unverified: is a second reading of the bytecode (or the team's source) consistent with registerKey being the only way to set a first key other than importKey?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
