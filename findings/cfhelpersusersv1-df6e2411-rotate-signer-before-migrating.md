---
id: cfhelpersusersv1-df6e2411-rotate-signer-before-migrating
format: 2
title: Cofund members must rotate their key before their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a key holder's account takes real code; the seat can move to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  name: CFHelpersUsersv1
  code: verified
  code_url: https://etherscan.io/address/0xdf6e2411c519bfd959472e0b90ab334d742f57af#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 333
impact: liveness
action: Tell every member and admin to move their seat to a fresh key with rotateUser before their account takes
  real code.
evidence_level: source
checks:
- id: code
  code: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  is: contract
  bytes: 9227
  says: the address runs the helper's own code, not a proxy or a delegation
  for:
  - notes
- id: cofund
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CofundEIP712.sol
  line: 36
  has: string private constant _NAME = "Cofund";
  says: the verified source names the system Cofund
  for:
  - what
- id: recover
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  lines:
  - 602
  - 614
  has: (address signer, ECDSA.RecoverError err, ) = ECDSA.tryRecover(
  says: each signature is recovered with ECDSA and any failed recovery reverts
  for:
  - evidence-1
  - justification
  - what
- id: no-erc1271
  selector: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 path for accounts that hold code
  for:
  - justification
  - what
- id: admin
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  lines:
  - 323
  - 330
  has: address admin = _recover(digest, adminSignature);
  says: the authorising admin is recovered and must be a member of the client in the state contract
  for:
  - evidence-1
  - what
- id: active-admin
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  lines:
  - 686
  - 702
  has: function _requireSignerIsActiveAdmin(
  says: a signer must be a registered, active admin of that client in the state contract
  for:
  - notes
- id: founder
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  lines:
  - 199
  - 200
  has: if (_recover(digest, founderSignature) != founder)
  says: creating a client needs the founder's own signature
  for:
  - what
- id: invitee
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  lines:
  - 354
  - 357
  has: if (_recover(digest, inviteeSignature) != invitee)
  says: a new member's own signature must recover to the address being seated
  for:
  - what
- id: rotate-self
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  lines:
  - 531
  - 542
  has: if (_recover(digest, currentKeySignature) != user.addr)
  says: a self rotation needs the key the state contract records for the seat
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-recovery
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  lines:
  - 543
  - 548
  has: uint256 required = stateContract.getActiveAdmins(clientId) > 1
  says: a lost key is replaced by active admins' signatures, two when the client has more than one
  for:
  - action
  - evidence-2
- id: rotate-write
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  line: 561
  has: return stateContract.rotateUser(clientId, userId, newAddress);
  says: the rotation writes the new address into the state contract
  for:
  - action
  - evidence-2
  - justification
- id: state
  call: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  fn: stateContract()(address)
  is: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  says: the state contract this helper reads seats from
  for:
  - evidence-3
- id: users-helper
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: helperContracts(string)(address)
  args:
  - users
  is: '0xDF6e2411c519bFD959472E0b90ab334d742f57aF'
  says: the state contract names this helper as its users helper
  for:
  - evidence-3
- id: seat
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: getUserIdByAddress(address,bytes32)(string)
  args:
  - '0xfe3D9A868E4bC04A6FEbD81470733Cbe4B7c14fC'
  - '0xbdce626cd2bdc01c2a4bba6763020aacded71a507a588ff8b8dc4f31999193ed'
  is: 690f8e02-4da3-5c91-90e9-86547c50a6f5
  says: a live seat is bound to that address in the state contract
  for:
  - evidence-3
- id: sole-admin
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: getActiveAdmins(bytes32)(uint256)
  args:
  - '0xb9f40e6671967dff2d785b0b48f75cda5d336bb86869d4be1a3a599b7f4e0e8e'
  is: 1
  says: a client can be left with a single active admin
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df6e2411, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CFHelpersUsersv1, verified, holds nothing. Cofund membership is authorised only by ECDSA signatures
    checked through _recover against the founder, the invited member, or a key the state contract holds; no ERC-1271
    path exists. rotateUser moves a seat on the current key''s or the admins'' signatures and writes it into the
    state contract, and the state refuses a direct rotation by anyone else. A key whose account takes real code
    must be rotated before it migrates; a client with one active admin has only that key to authorise the rotation.
    PQ-17, INFORMATIONAL, liveness. The dossier''s two replays are ERC-4337 bundles relayed through the sponsor
    guard and report success in every run (the real-code run used 168,029 gas against 495,355), so neither is cited
    and the card rests on source. project left empty: the source names only Cofund. The refuter agreed and could
    not check EIP-8151''s own behaviour without a fork engine.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _recover compares each ECDSA signature with a key the state contract records (no ERC-1271), rotateUser moves a seat on the current key's or the admins' signatures, and the state refuses a direct rotation; the card rests on source, not on the unrelated replays."
  claims: "33d3eca5b93ca9c153594f96a086bf6b9f22b317ebe9bd39368750676fdf9e37"
related: []
---

## What happens

Cofund membership — creating a client, adding, removing or rotating members — needs ECDSA signatures checked against the founder, the invited member, or a key the state contract holds. A key whose account takes real code is no longer accepted; its holder cannot act until the seat moves to a new key.

## Evidence

- [CFHelpersUsersv1](https://etherscan.io/address/0xdf6e2411c519bfd959472e0b90ab334d742f57af#code) recovers each signature with ECDSA and checks the recovered address against a key the state contract records for the client.
- [rotateUser](https://etherscan.io/address/0xdf6e2411c519bfd959472e0b90ab334d742f57af#code) moves a seat to a new key on the current key's signature, or on the client's admins' signatures.
- The [state contract](https://etherscan.io/address/0xd59efc1803fb72231db0b6a872a9c22d8a0102c0#code) names this helper for user management and records key 0xfe3D9A86…14fC for one of its seats.

## Reviewer notes

### Mechanism

_recover (CFHelpersUsersv1.sol 602-614) calls ECDSA.tryRecover and reverts InvalidSignature on any failure, so only a plain ECDSA key acts; there is no ERC-1271 branch. createClient (199-200) requires the founder's own signature; addUser recovers the authorising admin and requires the state contract to know them as an active admin of the client (323-337), and the invitee's signature must recover to the invitee (354-357); completeOnboarding (248-263) and removeUser (470-478) require active admins. rotateUser (501-562): the incoming key signs (528-529); the self path requires the current key to equal the address the state contract holds for the seat (536-542); the recovery path takes active admins' signatures, two when the client has more than one admin (543-556); then state.rotateUser writes the new address (561). Under EIP-8151 a key whose account has real code is not recovered, so the holder must rotate before migrating; a client with one active admin has only that key to authorise a rotation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not a proxy and not a delegation: 9,227 bytes of the helper's own code run at the address at the block.
- Ruled out: No ERC-1271: isValidSignature(bytes32,bytes) is absent from the runtime code, and _recover reverts on any failed recovery (602-614).
- Ruled out: The two replays the dossier holds are ERC-4337 bundles that reach this helper through the sponsor guard. Both succeed in every run recorded; the one run with real code at the signer still reports success but used 168,029 gas against 495,355, so a top-level status says nothing about this contract's check, and neither replay is cited.
- Ruled out: The founder's signature in createClient and the invitee's in addUser are checks on the account being entered, a different pattern's shape; the stored-key path that authorises membership changes is what this card covers.
- Ruled out: No gas amount is fixed for the recovery: the signature check is a Solidity library call that forwards all gas, so this is not a fixed-gas finding.
- Ruled out: EIP-8151 still recovers a key that holds an EIP-7702 delegation; only an account that takes real code loses the path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
