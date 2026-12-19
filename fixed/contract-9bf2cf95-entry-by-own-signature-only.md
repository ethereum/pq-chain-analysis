---
id: contract-9bf2cf95-entry-by-own-signature-only
format: 2
title: Keys whose accounts take real code can no longer register here
status: candidate
severity: INFORMATIONAL
justification: Breaks only when a key moves its own account to real code; entries already made are not affected.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  code: bytecode
  code_url: https://etherscan.io/address/0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Register each key here before moving its account to real code; an EIP-7702 delegation keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  is: contract
  bytes: 12736
  says: the address holds the 12,736-byte runtime code read here
  for:
  - what
- id: reg-fn
  bytecode: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  has: 6367001bf714610452
  says: the dispatcher sends selector 0x67001bf7, the registration function, to 0x0452
  for:
  - evidence-1
  - what
- id: reg-body
  bytecode: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  has: 5b610286610460366004612ad0565b61129b56
  says: from 0x0452 the arguments are decoded and control jumps straight to the registration body at 0x129b, with
    no modifier
  for:
  - what
- id: entry-new
  bytecode: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  has: 8581165f9081526020819052604090205416156112d357604051630ea075bf60e21b
  says: registration requires the key's slot-0 entry to be empty, else it reverts
  for:
  - action
  - what
- id: entry-sig
  bytecode: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  has: 846001600160a01b03166113036112fc8787876105e7565b84846121d3565b6001600160a01b031614155b1561132d57
  says: registration recovers the signer of the register hash and requires it to equal the key argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  has: 6020604051602081039080840390855afa158015
  says: the recover helper calls the precompile with all remaining gas
  for:
  - what
- id: reg-msg
  bytecode: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  has: 7373762d646b6d733a72656769737465723a7631
  says: the registration message prefix 'ssv-dkms:register:v1' is in the code
  for:
  - evidence-1
  - what
- id: entry-store
  bytecode: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  has: 80546001600160a01b031916948916948517905590518681527f05859bc90e4a684911ba3f3500245d5ae86aa9a7872b2d7fe0124a0c11ef79
  says: registration stores the controller in the key's entry and emits the registration event
  for:
  - action
  - what
- id: ctl-direct
  bytecode: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  has: '60409020548391163314'
  says: the controller functions compare the key's stored controller with the caller
  for:
  - what
- id: ctl-1271
  bytecode: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  has: 876001600160a01b03163b1115611a34575f5f886001600160a01b0316631626ba7e85
  says: signed controller actions ask a controller with code through ERC-1271 before any ECDSA recovery
  for:
  - justification
- id: reassign-fn
  bytecode: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  has: 5b610286610473366004612965565b61139356
  says: selector 0x6d435421 decodes its arguments and jumps to its body at 0x1393
  for:
  - what
- id: reassign-guard
  bytecode: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  has: 5f90815260208190526040902054839116331415806113bb575033155b156113d957
  says: that body reverts unless the key's stored controller is the caller and the caller is nonzero
  for:
  - what
- id: reassign-store
  bytecode: '0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d'
  has: 7fc8894f26f396ce8c004245c8b7cd1b92103a6e4302fcbab883987149ac01b7ec91a4506001600160a01b039182165f90815260208190526040902080546001600160a01b03191691909216179055
  says: it then emits its event and writes a new controller into the key's existing slot-0 entry
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9bf2cf95, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Card check said unproven: nothing showed no other writer of a key''s entry. Reader added bytecode
    checks for the controller''s reassignment and moved ''no other way in'' to Questions; the card stays a candidate.
    Moved to entry-by-own-signature-only, PQ-21.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registration requires the recovered signer to equal the key and an empty entry (entry-sig, entry-new); reassignment only moves an existing entry; card states the path is live"
  claims: "34b16fd649d66826e30d07adf33c1bf23552a6d5a8b4a5a06ea03de849072534"
related: []
---

## What happens

This contract records a controlling address for each key address, and that controller then acts for the key. A key is entered with its own ECDSA signature; its controller can later pass the entry on. A key whose account takes real code can no longer register; an EIP-7702 delegation keeps working.

## Evidence

- The [registration function](https://etherscan.io/address/0x9bf2cf95391ae3dd1b6210d199231a58aeadc45d#code) recovers the signer of the register message and requires it to be the key being entered.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. Selector 0x67001bf7 decodes (key, controller, uint256, bytes sig) and jumps to 0x129b with no modifier. It requires mapping slot 0 [key] to be empty (else error 0x3a81d6fc), the controller nonzero, then builds a personal-sign hash of 'ssv-dkms:register:v1' with the arguments and calls the recover helper at 0x21d3, which calls the ecrecover precompile with all remaining gas. The result must equal the key argument (else error 0x5118d095). It then stores slot0[key] = controller (0x135b) and emits 0x05859bc9. Selector 0x6d435421 (body 0x1393) requires slot0[key] == CALLER and a nonzero caller, then rewrites slot0[key] at 0x144e, so it only hands on an entry that exists. No pause, owner or deadline guards registration: the path is live at the block. Signed controller actions (0x4b69ac55, 0x4ba6ed1f) check the stored controller code-first through ERC-1271 (0x1946 EXTCODESIZE, 0x1959 isValidSignature), so they are not affected.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old claim of a rotatable stored signer: the signed controller actions ask a controller with code through ERC-1271 first (0x193c-0x1a33), and the controller can reassign its entry directly (0x13a8-0x13b1), so no stored key must rotate.
- Ruled out: a fixed gas amount for the recovery: the only call to the precompile forwards GAS (0x22bf).
- Ruled out: another way to create an entry: a reading of every SSTORE finds none (see Questions), but no bytecode check can show that no other writer exists, so the card does not say registration is the only way.
- Ruled out: a pause, owner or deadline on registration: the dispatcher jumps from decoding straight into the body, whose only guards are the empty entry, a nonzero controller and the signature.

### Questions

- Is registration (0x67001bf7) the only way to create a key's entry? The code has 13 SSTORE sites (a 0x55 byte at 0x31a7 is metadata): 0x135b (registration, behind the key's signature and an empty entry) and 0x144e (0x6d435421, behind caller == current controller) write slot 0; 0x1abe (slot 7 nonce, in the signature checker 0x18d7), 0x1af7 (slot 6), 0x1e1f (slot 1), 0x1e94 (slot 2), 0x1f20 (slot 4), 0x2d7d/0x2d8b (slot 5) and 0x2e0b/0x2e31/0x2e59/0x2e66 (slot 3) write other mappings, each from a function that first requires an existing entry. A reviewer can confirm this from the code; no re-runnable check proves the absence.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
