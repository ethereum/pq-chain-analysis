---
id: cfhelperspoliciesv1-d274e8f3-rotate-signer-before-migrating
format: 2
title: Cofund policy admins must rotate their key before their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an admin's account takes real code; the seat can move to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd274e8f34e948cd15b212d797f92918ab0b70b65'
  name: CFHelpersPoliciesv1
  code: verified
  code_url: https://etherscan.io/address/0xd274e8f34e948cd15b212d797f92918ab0b70b65#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 54
impact: liveness
action: Tell each client's admins to move their seat to a new key with rotateUser before their accounts take real
  code.
evidence_level: source
checks:
- id: cofund
  source: '0xd274e8f34e948cd15b212d797f92918ab0b70b65'
  file: contracts/CofundEIP712.sol
  line: 36
  has: string private constant _NAME = "Cofund";
  says: the verified source names the signing domain Cofund
  for:
  - what
- id: activate
  source: '0xd274e8f34e948cd15b212d797f92918ab0b70b65'
  file: contracts/CFHelpersPoliciesv1.sol
  lines:
  - 234
  - 256
  has: _requireActivationConsensus(
  says: a transfer policy is activated only after the admin-signature consensus check
  for:
  - what
- id: consensus
  source: '0xd274e8f34e948cd15b212d797f92918ab0b70b65'
  file: contracts/CFHelpersPoliciesv1.sol
  lines:
  - 402
  - 423
  has: if (signatures.length < required) revert SignerCountMismatch();
  says: an activation needs at least the required number of distinct signatures in ascending order
  for:
  - evidence-1
  - what
- id: admin
  source: '0xd274e8f34e948cd15b212d797f92918ab0b70b65'
  file: contracts/CFHelpersPoliciesv1.sol
  lines:
  - 425
  - 439
  has: if (!user.active || !user.isAdmin) revert InvalidSigner();
  says: each signer must be an active admin of the client in the state contract
  for:
  - what
- id: required
  source: '0xd274e8f34e948cd15b212d797f92918ab0b70b65'
  file: contracts/CFHelpersPoliciesv1.sol
  lines:
  - 217
  - 225
  has: 'return threshold == 1 ? activeAdmins : 2;'
  says: a threshold-1 policy needs every active admin and any other policy needs two
  for:
  - notes
- id: deactivate
  source: '0xd274e8f34e948cd15b212d797f92918ab0b70b65'
  file: contracts/CFHelpersPoliciesv1.sol
  lines:
  - 357
  - 368
  has: address admin = _recover(digest, adminSignature);
  says: a deactivation recovers one signature and requires that account to be an active admin
  for:
  - what
- id: recover
  source: '0xd274e8f34e948cd15b212d797f92918ab0b70b65'
  file: contracts/CFHelpersPoliciesv1.sol
  lines:
  - 441
  - 452
  has: (address signer, ECDSA.RecoverError err, ) = ECDSA.tryRecover(
  says: each signature is recovered with ECDSA and any failed recovery reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd274e8f34e948cd15b212d797f92918ab0b70b65'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 153
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, whose empty answer counts as a failure
  for:
  - evidence-1
  - what
- id: no-erc1271
  selector: '0xd274e8f34e948cd15b212d797f92918ab0b70b65'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 path for an account that holds code
  for:
  - what
- id: rotate-newkey
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  lines:
  - 527
  - 529
  has: if (_recover(digest, newKeySignature) != newAddress)
  says: the incoming key must sign the rotation
  for:
  - action
  - evidence-2
- id: rotate-self
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  line: 541
  has: if (_recover(digest, currentKeySignature) != user.addr)
  says: a seat moves on a signature of the key it holds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-admins
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  lines:
  - 545
  - 548
  has: uint256 required = stateContract.getActiveAdmins(clientId) > 1
  says: without the current key, two active admins' signatures move the seat
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-write
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  line: 561
  has: return stateContract.rotateUser(clientId, userId, newAddress);
  says: the users helper writes the new address into the state contract
  for:
  - action
  - evidence-2
  - what
- id: users-helper
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: helperContracts(string)(address)
  args:
  - users
  is: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  says: the state accepts user rotations only from this users helper
  for:
  - action
  - evidence-2
- id: rotate-gate
  source: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  file: contracts/CFHelpersStatev1.sol
  lines:
  - 294
  - 300
  has: if (msg.sender != helperContracts["users"]) revert UnauthorizedCaller();
  says: the state changes a seat's address only when the users helper calls it
  for:
  - notes
- id: policies-helper
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: helperContracts(string)(address)
  args:
  - policies
  is: '0xd274e8f34e948cd15b212d797f92918ab0b70b65'
  says: this address is the state's policies helper at the block
  for:
  - evidence-3
- id: activate-gate
  source: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  file: contracts/CFHelpersStatev1.sol
  lines:
  - 336
  - 337
  has: if (msg.sender != helperContracts["policies"])
  says: only the policies helper can write a policy into the state
  for:
  - evidence-3
- id: policy
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: getPolicy(bytes32,string)((bool,string,string,bytes32[],uint256,(address,string),(uint256,address,address[]),bool))
  args:
  - '0x6224c85d86b664145a97e7f5d5ed7186709ee63895b96c3a5c983b1351378c10'
  - 19bdd84c-5a2d-4fdd-bdf5-3355c72f2dce
  is:
  - true
  - agent helper policy
  - Contractor_Stipend
  - - '0xe5a3f468020fe2d8ad186ae6c6d73ca9dbaa1b2ddfd1e7d3e516aea6e4a6064e'
    - '0x3314ca346977220a4dcfec43020d25792c34fdda82c2b98ba970501d3d880b56'
  - 2
  - - '0x0000000000000000000000000000000000000000'
    - ''
  - - 10000000
    - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - []
  - false
  says: a policy of that client is active at the block
  for:
  - evidence-3
- id: admins
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: getActiveAdmins(bytes32)(uint256)
  args:
  - '0x6224c85d86b664145a97e7f5d5ed7186709ee63895b96c3a5c983b1351378c10'
  is: 3
  says: that client has three active admins at the block
  for:
  - evidence-3
- id: onboarding
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: onboardingComplete(bytes32)(bool)
  args:
  - '0x6224c85d86b664145a97e7f5d5ed7186709ee63895b96c3a5c983b1351378c10'
  is: true
  says: that client's onboarding is complete, so the standing signature rule applies
  for:
  - notes
- id: code
  code: '0xd274e8f34e948cd15b212d797f92918ab0b70b65'
  is: contract
  bytes: 7727
  says: the address runs the helper's own code, not a proxy or a delegation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d274e8f3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CFHelpersPoliciesv1: a PQ-17 migration notice, kept. Policy activation and deactivation are authorised
    only by ECDSA signatures of the active admins held in the state contract (policies 441-452 revert on a failed
    ecrecover), and a seat is moved with rotateUser on the users helper 0xdf6e2411 (users 527-561, state 294-320).
    The live state is client 0x6224c85d with three active admins, onboarding complete and an active policy. The
    dossier''s only replay succeeds in all four runs, so it is not cited; the card rests on source. INFORMATIONAL,
    PQ-17, liveness. The refuter agreed with no objection, noting that a single-admin client''s recovery path needs
    one signature (line 545) while a multi-admin one needs two, so a migrating admin must move its seat before its
    account takes real code either way.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds on the verified source and the state at the block: policy activation and deactivation require ECDSA signatures of the active admins and revert on a failed recovery, a seat is moved with rotateUser on the users helper, the live client has three active admins and an active policy, and the dossier's replay succeeds in every run so it is not cited. An admin whose account takes real code must move its seat first, which is the PQ-17 notice."
  claims: "7b8b5e3b819071c487bfd25663de1f86d41a72515081abfc088d9c4306783f7e"
related: []
---

## What happens

Cofund clients activate and deactivate policies with EIP-712 signatures from their active admins. An admin whose account takes real code is no longer recovered, so its signature is refused; the seat must move to a new key. An EIP-7702 delegation keeps working.

## Evidence

- [CFHelpersPoliciesv1](https://etherscan.io/address/0xd274e8f34e948cd15b212d797f92918ab0b70b65#code) recovers each admin signature with ECDSA and reverts when the recovery fails.
- [rotateUser](https://etherscan.io/address/0xdf6e2411c519bfd959472e0b90ab334d742f57af#code) moves a seat to a new key: the incoming key signs, and the current key or two active admins authorise it.
- The [state contract](https://etherscan.io/address/0xd59efc1803fb72231db0b6a872a9c22d8a0102c0#code) names this helper for policies and holds an active policy of a client with three active admins.

## Reviewer notes

### Mechanism

activateTransferPolicy (234-274) and activateTransactionPolicy (278-321) check the company hash and the inputs, spend the authId in State (249, 293), then call _requireActivationConsensus (402-423). requiredPolicyActivationSignatures (217-225) asks one signature while onboarding is open or the client has at most one admin, all active admins for a threshold-1 policy, and two otherwise. Every signature goes through _recover (441-453), must come in ascending address order, and _requireSignerIsActiveAdmin (425-439) requires the state to know the address as an active admin of the client. deactivatePolicy (335-372) recovers one signature (357) and requires that account to be an active admin (358-368). _recover calls ECDSA.tryRecover, which is the ecrecover precompile (ECDSA.sol 148-153); under EIP-8151 the precompile returns nothing for an account with real code, so the call reverts InvalidSignature. There is no ERC-1271 branch. The address a seat is bound to is replaced through the users helper's rotateUser (501-561): the incoming key signs (528-529), then either the current key (541) or two active admins (545-548) authorise, and state.rotateUser writes the new address (561), which the state accepts only from the users helper (State 294-300). At the block this address is the state's policies helper; client 0x6224c85d (sha256 of its company name) has three active admins, onboarding complete, and an active policy 19bdd84c.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not a proxy or a delegation: 7,727 bytes of the helper's own code run at the address, with no upgrade path and no admin.
- Ruled out: No ERC-1271 path: isValidSignature(bytes32,bytes) is absent from the code and _recover reverts on failure (441-453).
- Ruled out: No unsigned path: the three state-changing functions all check admin signatures, and owner() and transferOwnership(address) selectors are absent.
- Ruled out: Not a fixed-gas finding: _recover forwards all gas to the precompile.
- Ruled out: Not a signature another party holds: each signature is checked in the call that uses it.
- Ruled out: The dossier's replay 0x096c1983 is an ERC-4337 bundle that carries an activateTransferPolicy call; the engine records success in all four runs, including with real code at the signer (524,950 gas against 1,036,688), so it does not show this check failing and is not cited.
- Ruled out: EIP-8151 still recovers an account that holds an EIP-7702 delegation; only an account that takes real code loses the path.
- Ruled out: Onboarding is complete for the client checked, so the standing rule applies.
- Ruled out: Copies: one address runs this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
