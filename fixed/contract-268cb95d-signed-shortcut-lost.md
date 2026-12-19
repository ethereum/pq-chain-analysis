---
id: contract-268cb95d-signed-shortcut-lost
format: 2
title: Owner's signed actions stop once the owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the owner's relayed signed path stops; the owner can still run the same action by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x268cb95ddde542cb5bb641f229cbe2e9dd8ea1b1'
  code: bytecode
  code_url: https://etherscan.io/address/0x268cb95ddde542cb5bb641f229cbe2e9dd8ea1b1#code
  proxy_of: '0x7825a0c45daf9b43b70e417bd2e022860531db83'
  copies: 3
  family: 4ef1016ddc46880cbd6697a62bd43ff7
  upgradeable: 'no'
  admin: '0x6d7c52c97bf90fb6f09338c069c21ba3bf46e681'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call the contract directly from the owner account once it takes real code; actions it signed for others
  to submit stop working.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x268cb95ddde542cb5bb641f229cbe2e9dd8ea1b1'
  has: 363d3d373d3d3d363d737825a0c45daf9b43b70e417bd2e022860531db835af4
  says: the address is an EIP-1167 clone of 0x7825a0c45daf9b43b70e417bd2e022860531db83
  for:
  - evidence-1
- id: recover
  bytecode: '0x7825a0c45daf9b43b70e417bd2e022860531db83'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - justification
  - what
- id: compare
  bytecode: '0x7825a0c45daf9b43b70e417bd2e022860531db83'
  has: 5b6003546001600160a01b0390811691161461082e5760405162461bcd60e51b8152602060048201526011602482015270696e76616c6964207369676e617475726560781b
  says: the recovered address must equal the owner in slot 3, else it reverts with 'invalid signature'
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  bytecode: '0x7825a0c45daf9b43b70e417bd2e022860531db83'
  has: 5b428310156106d857
  says: the signed function first checks the current time against a deadline argument
  for:
  - what
- id: signedrun
  bytecode: '0x7825a0c45daf9b43b70e417bd2e022860531db83'
  has: 5b61084d8635610840602089018961222f565b61069460408b018b61222f56
  says: after the signature check the signed function jumps to 0x0694, which runs the action routine 0x0b64
  for:
  - what
- id: direct
  bytecode: '0x7825a0c45daf9b43b70e417bd2e022860531db83'
  has: 5b6003546001600160a01b03163314610675576040516330cd747160e01b815260040160405180910390fd5b61031b8135610687602084018461222f565b610694604086018661222f565b610b6456
  says: a function open only to the owner as caller runs the same action routine 0x0b64 with no signature
  for:
  - action
  - justification
  - what
- id: setonce
  bytecode: '0x7825a0c45daf9b43b70e417bd2e022860531db83'
  has: 5b6003546001600160a01b03161561047b5760405163cf04b1bb60e01b815260040160405180910390fd5b600380546001600160a01b0319166001600160a01b038316908117909155
  says: setOwner writes slot 3 only while it is empty, so the owner cannot be replaced once set
  for:
  - what
- id: owner
  storage: '0x268cb95ddde542cb5bb641f229cbe2e9dd8ea1b1'
  slot: '0x3'
  is: '0x0000000000000000000000006d7c52c97bf90fb6f09338c069c21ba3bf46e681'
  says: the owner the signature is compared with is 0x6d7c52c9
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0x6d7c52c97bf90fb6f09338c069c21ba3bf46e681'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
- id: nonces
  call: '0x268cb95ddde542cb5bb641f229cbe2e9dd8ea1b1'
  fn: nonces(address)(uint256)
  args:
  - '0x6d7c52c97bf90fb6f09338c069c21ba3bf46e681'
  is: '0'
  says: 'the owner''s signed-action counter is 0: no signed action has been used here'
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-268cb95d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating to PQ-19 (signed shortcut lost), INFORMATIONAL, as the
    author found. 0x268cb95d runs unverified code whose owner-signed function b52acf79 recovers the signer with
    ecrecover (all gas, no ERC-1271) and compares it with the owner in slot 3, while the owner-only function afa3b97b
    runs the same action routine directly; setOwner writes slot 3 only while it is empty, so the old claim that
    the key can be rotated was wrong. An owner whose account takes real code keeps the direct path. Owner 0x6d7c52c9
    has no code; its signed-action nonce is 0 and the address holds no ETH. Bytecode evidence only, so it stays
    a candidate. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed 0xb52acf79 requires recovered == slot-3 owner then runs routine 0x0b64; owner-only 0xafa3b97b runs the same routine directly; setOwner is set-once; all checks pass"
  claims: "4feb28ce31a30268cfc97f7df0cebdef47e56b0b2fef52b51690cdcd0d384b40"
related: []
---

## What happens

This contract runs actions for one owner, set once for good. Anyone can submit an action the owner signed; the ECDSA signature must recover to the owner. An owner whose account takes real code loses that signed path (an EIP-7702 delegation still works) but can still call the action directly.

## Evidence

- [Code](https://etherscan.io/address/0x268cb95ddde542cb5bb641f229cbe2e9dd8ea1b1#code): a clone whose logic compares the recovered signer with the stored owner and reverts with "invalid signature" otherwise.
- The [owner](https://etherscan.io/address/0x6d7c52c97bf90fb6f09338c069c21ba3bf46e681) is an account without code and has never used the signed path here.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of 0x7825a0c4 (unverified). Selector 0xb52acf79 checks block.timestamp against a deadline argument (offset 0x699, error 'expired'), builds an EIP-712 digest (domain 'Brev', version '1') that includes the owner's nonce (mapping slot 2, incremented at 0x74a), recovers it with OpenZeppelin-style tryRecover (STATICCALL to precompile 1 with all gas, 0x1b95), and requires the result to equal the address in slot 3 (0x7dd, revert 'invalid signature'); it then runs the action routine at 0x0b64 (offset 0x82e via 0x0694). Selector 0xafa3b97b (0x64a) requires CALLER == slot 3 and runs the same routine 0x0b64 with the same struct fields. setOwner (0x13af4035, 0x451) writes slot 3 only while it is zero (error 0xcf04b1bb); the only other SSTORE is the nonce increment, so the owner cannot be replaced. The clone target has no DELEGATECALL and no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: the earlier claim that setOwner hands the key over: setOwner reverts once slot 3 is set (offset 0x451), so the key cannot be rotated; the root issue is the lost signed shortcut, since a direct owner-only path runs the same routine.
- Ruled out: an ERC-1271 path for an owner with code: the final selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes all remaining gas (GAS then STATICCALL at 0x1b94).
- Ruled out: the two other addresses said to run this code were not examined; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
