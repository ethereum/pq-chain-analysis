---
id: contract-5e8c362d-fixed-signer
format: 2
title: Collection whitelisting stops if its owner account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner's fixed key signs invitations; if that account takes real code, no new participant can
  be whitelisted.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  code: bytecode
  code_url: https://etherscan.io/address/0x5e8c362dbbafc681495ff777639b9879cce92ce2#code
  proxy_of: '0x2388266a3eb3bfe87771cb0cc316e440edc57384'
  copies: 1
  upgradeable: 'no'
  admin: '0xe10824fd1ffb9951215025eb26cda42d2d8d9c4c'
value:
  usd: 296
  whose: mixed
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep this owner account without real code, or deploy a new collection with a new owner key before it migrates.
evidence_level: bytecode
checks:
- id: clone-code
  code: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  is: contract
  bytes: 45
  says: the address is a 45-byte contract
  for:
  - evidence-3
- id: clone-target
  bytecode: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  has: 732388266a3eb3bfe87771cb0cc316e440edc573845af4
  says: the 45-byte code is an EIP-1167 clone of the implementation
  for:
  - action
  - evidence-3
- id: impl-code
  code: '0x2388266a3eb3bfe87771cb0cc316e440edc57384'
  is: contract
  bytes: 13838
  says: the implementation holds 13,838 bytes of code
  for:
  - evidence-3
- id: impl-slot
  storage: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x2388266a3eb3bfe87771cb0cc316e440edc57384'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo function
  for:
  - action
  - evidence-3
- id: no-upgrade2
  selector: '0x2388266a3eb3bfe87771cb0cc316e440edc57384'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall function
  for:
  - action
  - evidence-3
- id: no-owner-setter
  selector: '0x2388266a3eb3bfe87771cb0cc316e440edc57384'
  fn: transferOwnership(address)
  absent: true
  says: the implementation has no transferOwnership function
  for:
  - action
  - justification
- id: add-selector
  bytecode: '0x2388266a3eb3bfe87771cb0cc316e440edc57384'
  has: 6257854d1461029857
  says: the dispatcher routes selector 0x0057854d (addParticipant)
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x2388266a3eb3bfe87771cb0cc316e440edc57384'
  has: 600186848484604051600081526020016040526040516115f394939291906131f7565b6020604051602081039080840390855afa15
  says: the signature routine calls address 0x01 with all gas
  for:
  - evidence-1
  - what
- id: owner-slot
  storage: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  slot: '0x33'
  is: '0xe10824fd1ffb9951215025eb26cda42d2d8d9c4c'
  says: slot 0x33 holds the owner 0xe10824fd1ffb9951215025eb26cda42d2d8d9c4c
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xe10824fd1ffb9951215025eb26cda42d2d8d9c4c'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xe10824fd1ffb9951215025eb26cda42d2d8d9c4c'
  is: 941
  says: the owner account has sent 941 transactions
  for:
  - evidence-2
- id: flag
  storage: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  slot: '0x0'
  is: 1
  says: the initialization flag in slot 0 is set
  for:
  - action
  - evidence-2
  - justification
- id: init-closed
  call: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  data: '0x4d12d4b600000000000000000000000000000000000000000000000000000000000000bb000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000001410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014200000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x7f000000000000000000000000000000000000000000000000000000000000000160005260206000f3'
  reverts_with: Contract instance has already been initialized
  says: 'the one-time initializer reverts: it has already run'
  for:
  - action
  - evidence-2
  - justification
- id: sig-ok
  call: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  data: '0x0057854d00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000cafe0000000000000000000000000000000000000000000000000000000000000041b5531d3e4f213c00fe7a6e2293a89b6637730b4323499ce7bceea6b7dc40c1ba01d2364ced303ce144149c87c10b6e9300495ebac708ab0f0be7302a1fce3c0c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000cafe'
  override:
    '0x5e8c362dbbafc681495ff777639b9879cce92ce2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000033': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: a signature from the address in slot 0x33 is accepted
  for:
  - evidence-1
  - justification
  - what
- id: sig-bad
  call: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  data: '0x0057854d00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000cafe0000000000000000000000000000000000000000000000000000000000000041e7c8ec7f639b31c64d0c7028295e335475d0b52762ed2cccd0c5d94a3c5c3d631ed3fafda90feabb097ae93ad8890c0e82bf6f132dbeed84b763b7a5d5f3ab221c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000cafe'
  override:
    '0x5e8c362dbbafc681495ff777639b9879cce92ce2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000033': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'Collection: signature is invalid'
  says: a signature from another key is rejected as invalid
  for:
  - evidence-1
  - justification
  - what
- id: sig-real
  call: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  data: '0x0057854d00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000cafe0000000000000000000000000000000000000000000000000000000000000041b5531d3e4f213c00fe7a6e2293a89b6637730b4323499ce7bceea6b7dc40c1ba01d2364ced303ce144149c87c10b6e9300495ebac708ab0f0be7302a1fce3c0c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000cafe'
  reverts_with: 'Collection: signature is invalid'
  says: with the real stored owner the same signature is rejected
  for:
  - evidence-1
  - what
- id: sig-owner-caller
  call: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  data: '0x0057854d00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000004113541338755fd8093c2815c6a2cb181a548b35f7c1c46888ae3669f910fd8dfa110851856b5c1ee5d2dcd1a8ef939108347dd1adb551f8c38016b4db4823344d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  override:
    '0x5e8c362dbbafc681495ff777639b9879cce92ce2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000033': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'Collection: caller is owner or not in the invitation list'
  says: the owner cannot be the caller that submits the invitation
  for:
  - what
- id: withdraw-gate
  call: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  data: '0x6a474002'
  from: '0x000000000000000000000000000000000000cafe'
  reverts_with: 'Collection: account is not in whitelist'
  says: the withdrawal path refuses an account that is not whitelisted
  for:
  - whose
- id: owner-claim
  call: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  data: '0x6a474002'
  from: '0xe10824fd1ffb9951215025eb26cda42d2d8d9c4c'
  is: 0x
  says: the owner's whitelisted account can call the withdrawal path
  for:
  - whose
- id: owner-whitelisted
  storage: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  slot: '0xb190a213439df7f625d8998b6379d7c7854f863c07e7a46326f6ca984992e502'
  is: 1
  says: the owner address is marked whitelisted in mapping slot 0x73
  for:
  - whose
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  is: 163874411653161378
  says: the contract holds ETH at the block
  for:
  - whose
- id: name-call
  call: '0x5e8c362dbbafc681495ff777639b9879cce92ce2'
  fn: name()(string)
  is: CoCo Art
  says: the collection's name() returns CoCo Art
  for:
  - evidence-1
- id: ref-spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the pinned EIP-8151 returns no address when the recovered account has real code
  for:
  - justification
  - what
- id: ref-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text lets only the account's own code vouch via TSTORE
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5e8c362d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Contract 0x5e8c362d: a 45-byte EIP-1167 clone of 0x2388266a... running a CoCo Art collection; addParticipant
    recovers the signer with ecrecover over a preimage of the participants as 32-byte words, deadline, nonce and
    the clone address under the Ethereum signed-message prefix and requires it to equal the owner in slot 0x33 (0xe10824fd...,
    an EOA with nonce 941). The implementation''s one-time initializer (selector 0x4d12d4b6) already ran (slot 0
    is 1) and reverts now; no transferOwnership or upgrade exists, and a clone cannot be upgraded. The contract
    holds 96 in ETH claimable by whitelisted participants, the owner included (whose mixed). INFORMATIONAL PQ-17
    migration notice, unfixed third-party: participants submit the owner''s invitation list and cannot make the
    key vouch if its account takes real code; an EIP-7702 delegation keeps working. The team keeps the owner account
    without real code or deploys a new collection with a new owner key before it migrates. Refuter agreed, no objection;
    no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addParticipant recovers the signer with ecrecover and requires it to equal the owner in slot 0x33, which only the already-run initializer writes; submitters cannot make the owner vouch if its account takes real code (third-party)."
  claims: "ac7502ff07bc06a0ca157ba21952564294a4e0003e62b31e0773b30490d7f83c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a signature from the slot 0x33 owner passes and another key's is refused; the clone has no transfer or upgrade, and the owner can't be the submitter."
  claims: "795cc9ebba15c58d9c73e7d718e78c0f87dfa2061235ae015d6fa8d3712aad25"
related: []
---

## What happens

Owner-signed invitation lists are redeemed through addParticipant, which checks the signer against the stored owner. If the owner takes real code (a 7702 delegation still signs), EIP-8151 makes recovery return nothing, so no new participant is whitelisted; the submitter cannot make the key vouch.

## Evidence

- The [CoCo Art collection](https://etherscan.io/address/0x5e8c362dbbafc681495ff777639b9879cce92ce2#code) recovers the signer with ecrecover and requires it to equal the owner in slot 0x33; another key's signature reverts.
- The stored owner is [0xe108...9c4c](https://etherscan.io/address/0xe10824fd1ffb9951215025eb26cda42d2d8d9c4c), an EOA with 941 transactions; the one-time initializer that set it reverts now.
- The [clone](https://etherscan.io/address/0x5e8c362dbbafc681495ff777639b9879cce92ce2#code) is 45 bytes with its target fixed in code; the implementation has no upgrade function.

## Reviewer notes

### Mechanism

The clone delegates to 0x2388266a3eb3bfe87771cb0cc316e440edc57384 (13,838 bytes, unverified). addParticipant (selector 0x0057854d, PUSH3 in the dispatcher) hashes the participants (32-byte words), deadline, nonce and the clone address, applies the Ethereum signed-message prefix, recovers the signer with ecrecover and requires it to equal owner() (slot 0x33), else reverts 'Collection: signature is invalid'. The caller must be the participant at the given index, not the owner, not already whitelisted, with the deadline in the future and the nonce above the stored one; success marks the caller whitelisted and stores the nonce. The only write to slot 0x33 is the one-time initializer (selector 0x4d12d4b6, internal 0x18d8), which reverts once slot 0 is set; slot 0 is 1. The clone's 45-byte code fixes its target and the implementation has no upgrade or transfer-ownership function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The recovery forwards all gas (STATICCALL with GAS), so this is not a fixed-gas case; the gas price is not what stops a migrated owner.
- Ruled out: The owner cannot rotate the key: no transferOwnership or setOwner selector exists, and the only writer of slot 0x33 is the one-time initializer, which reverts now (slot 0 is 1).
- Ruled out: The recovered address is the stored owner, not the caller, and the caller must be a listed participant, so this is not a permit or a signed shortcut with a direct alternative.
- Ruled out: The signature is checked in the call that uses it, not re-checked after another party acted on it, so this is not voided-by-migration.
- Ruled out: The owner account is an EOA with no code at the block (nonce 941); the notice concerns the owner moving it to real code later.
- Ruled out: The contract is in use: it holds about 0.164 ETH, total supply is 5, and the owner is whitelisted with a claim; existing whitelisted participants keep their access.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
