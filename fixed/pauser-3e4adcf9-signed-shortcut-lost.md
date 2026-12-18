---
id: pauser-3e4adcf9-signed-shortcut-lost
format: 2
title: 'Symbiosis pauser: guardians with real code can no longer sign relayed pauses'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a guardian moves its account to real code; it can still pause by calling directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  name: Pauser
  code: verified
  code_url: https://etherscan.io/address/0x3e4adcf98e77f6d8022639f7135be4a3850033ed#code
  copies: 2
  family: 3762fc3280645897230400b977098ee4
  upgradeable: 'no'
  admin: '0x5112eba9bc2468bb5134cbfbeab9334edae7106a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16880
impact: liveness
action: Tell guardians that relayed signed pause orders stop once their account takes real code; they can still
  call pause directly.
evidence_level: source
checks:
- id: pause-ext
  source: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  file: contracts/emergency/Pauser.sol
  line: 108
  has: function pause(SafeModeOrder calldata _order, bytes calldata _signature) external {
  says: pause is open to any caller, who passes a guardian's order and signature
  for:
  - action
  - what
- id: recover
  source: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  file: contracts/emergency/Pauser.sol
  lines:
  - 197
  - 199
  has: ': ECDSA.recover(_orderHash, _signature);'
  says: with a signature, the guardian is the address recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  file: contracts/emergency/Pauser.sol
  lines:
  - 197
  - 198
  has: '? msg.sender'
  says: with an empty signature, the guardian is the caller itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: role
  source: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  file: contracts/emergency/Pauser.sol
  line: 201
  has: 'require(guardianRole[guardian] >= _requiredRole(_order), "Pauser: not authorized");'
  says: the signer or caller must hold the guardian role the pause needs
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: project
  source: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  file: contracts/emergency/SafeModeOrder.sol
  line: 28
  has: keccak256("SymbiosisSafeMode")
  says: the verified source names Symbiosis in the order's signing domain
  for:
  - what
- id: setter
  source: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  file: contracts/emergency/Pauser.sol
  line: 140
  has: function setGuardianRole(address _guardian, uint8 _role) external onlyOwner {
  says: the owner sets and replaces guardian roles
  for:
  - notes
- id: owner
  call: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  fn: owner()(address)
  is: '0x5112eba9bc2468bb5134cbfbeab9334edae7106a'
  says: the owner at the block
  for:
  - notes
- id: owner-threshold
  call: '0x5112eba9bc2468bb5134cbfbeab9334edae7106a'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs three signatures
  for:
  - notes
- id: not-paused
  call: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  fn: isPaused()(bool)
  is: 'false'
  says: the switch is not paused at the block
  for:
  - notes
- id: guardian
  call: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  fn: guardianRole(address)(uint8)
  args:
  - '0x74bcc68b52e3de4c105cee3eb1814fe496a60ab9'
  is: '2'
  says: the guardian recovered in the latest relayed pause holds the full role at the block
  for:
  - notes
- id: guardian-code
  code: '0x74bcc68b52e3de4c105cee3eb1814fe496a60ab9'
  is: empty
  says: that guardian has no code at the block
  for:
  - notes
- id: tx
  tx: '0x32830d2f5cfc7475ad566663eddd035b22dad2cc84ea53e028a57d1bfb2b4821'
  to: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  ok: true
  says: a pause call to this address that succeeded
  for:
  - evidence-2
- id: relayer-role
  call: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  fn: guardianRole(address)(uint8)
  args:
  - '0x67b64fe66bd1b8329bcbffa560df6f01a5d34ca0'
  is: '0'
  at: 26090619
  says: the sender of that transaction held no role, so only a signed order could pass
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3e4adcf9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Pauser (verified): a guardian authorises a pause either by an ECDSA signature relayed by anyone
    or by calling pause itself with an empty signature (Pauser.sol lines 197-201), with no ERC-1271 path; the owner,
    a 3-of-n Safe, can reset guardian roles. Moved from rotate-signer-before-migrating (PQ-17) to a signed-shortcut
    notice (PQ-19, INFORMATIONAL): a guardian whose account takes real code loses only the relayed signed pause
    and keeps the direct one. Not paused at the block. Refuter agreed; no correction by the reader.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _authorize (Pauser.sol:197-201) takes msg.sender when no signature is given, else ECDSA.recover; tx 0x3283\u2026 calls pause (0xc136d672) from a no-role sender with a 65-byte signature"
  claims: "3865a100276a7f2356cc00731ea90a6ae4b657e59b86a420dac45920d9b60167"
related: []
---

## What happens

Symbiosis's safe-mode switch pauses on an ECDSA-signed guardian order that anyone may relay, or on a direct call from a guardian. A guardian whose account takes real code loses the signed path but can still call pause itself; an EIP-7702 delegation keeps working.

## Evidence

- [_authorize](https://etherscan.io/address/0x3e4adcf98e77f6d8022639f7135be4a3850033ed#code) recovers the order's signer with ECDSA, or takes the caller when no signature is given, and checks its role.
- [A relayer with no role](https://etherscan.io/tx/0x32830d2f5cfc7475ad566663eddd035b22dad2cc84ea53e028a57d1bfb2b4821) paused the protocol with a guardian's signed order.

## Reviewer notes

### Mechanism

pause (Pauser.sol line 108) checks the chain and calls _pause, which checks the deadline, the order's digest against usedOrder, then _authorize (lines 192-202): with an empty signature the guardian is msg.sender, else ECDSA.recover of the EIP-712 digest (OpenZeppelin, which calls ecrecover and reverts on a zero result). The guardian must hold ROLE_SHORT for a pause within shortMaxDuration (7,200 s at the block) or ROLE_FULL otherwise. Under EIP-8151 a guardian with real code recovers nothing and its signed orders revert; the same guardian calling pause with an empty signature still passes. The owner, a Safe with threshold 3 at the block, sets roles with setGuardianRole (lines 140-146), so a guardian key can also be replaced. At the block the switch is not paused (isPaused false); guardian 0x74bcc68b52e3de4c105cee3eb1814fe496a60ab9 holds ROLE_FULL and has no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: PQ-17 (the row's old issue): the guardian keeps the same act by a direct call (lines 197-198), so the signed path is a shortcut beside it.
- Ruled out: PQ-15: a relayed order is checked in the same call that applies it; no party acts on it beforehand.
- Ruled out: an ERC-1271 path for guardians with code: _authorize has none (lines 192-202).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas (line 173).
- Ruled out: a closed path: pause is permissionless and the owner Safe can still set roles.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
