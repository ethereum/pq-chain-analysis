---
id: cfhelpersvaulttemplatev1-1-ce8635e5-rotate-signer-before-migrating
format: 2
title: Cofund vault policy signers must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; that signer or the client's admins can rotate
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce8635e5d0a0d2e9b9b8919d3a5d82ee390cc3d6'
  name: CFHelpersVaultTemplatev1_1
  project: cofund
  code: verified
  code_url: https://etherscan.io/address/0x0d922f158392ba241a87eae907ce785f85154827#code
  proxy_of: '0x0d922f158392ba241a87eae907ce785f85154827'
  copies: 33
  family: ea6ede942dc52e7f33fe22f2ff5abdb6
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have each policy signer rotate to a new key with rotateUser, signed by its current key, before its account
  takes real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0xce8635e5d0a0d2e9b9b8919d3a5d82ee390cc3d6'
  has: 730d922f158392ba241a87eae907ce785f851548275af4
  says: the address is a clone that delegates every call to the vault template
  for:
  - what
- id: clientid
  call: '0xce8635e5d0a0d2e9b9b8919d3a5d82ee390cc3d6'
  fn: clientId()(bytes32)
  is: '0x5ebe93265e2574c950adad9e9f3e7e7fdeaca3ed0a3a2e3b814bba12b1db2839'
  says: the clone is initialized for one client
  for:
  - what
  - whose
- id: state-addr
  call: '0xce8635e5d0a0d2e9b9b8919d3a5d82ee390cc3d6'
  fn: state()(address)
  is: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  says: the clone resolves policies and signers in this state contract
  for:
  - evidence-1
- id: vault-of
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: clientVaults(bytes32)(address,string)
  args:
  - '0x5ebe93265e2574c950adad9e9f3e7e7fdeaca3ed0a3a2e3b814bba12b1db2839'
  is:
  - '0xce8635e5d0a0d2e9b9b8919d3a5d82ee390cc3d6'
  - BUSINESS
  says: the state records this address as the client's vault
  for:
  - notes
- id: recover
  source: '0x0d922f158392ba241a87eae907ce785f85154827'
  file: contracts/CFHelpersVaultTemplatev1.sol
  line: 242
  has: address signer = ECDSA.recover(digest, signatures[i]);
  says: each policy signature is recovered with ECDSA, with no other way to ask a signer
  for:
  - evidence-1
  - justification
  - what
- id: resolve
  source: '0x0d922f158392ba241a87eae907ce785f85154827'
  file: contracts/CFHelpersVaultTemplatev1.sol
  lines:
  - 246
  - 251
  has: (bool ok, ) = state.resolvePolicySigner( clientId, policyId, signer ); if (!ok) revert InvalidSigner();
  says: each recovered address must resolve to an active signer of the policy in the state contract
  for:
  - evidence-1
  - what
- id: pay
  source: '0x0d922f158392ba241a87eae907ce785f85154827'
  file: contracts/CFHelpersVaultTemplatev1.sol
  lines:
  - 339
  - 341
  has: IERC20(token).trySafeTransfer(recipient, amount)
  says: after the signatures pass, executeTransfer sends the vault's tokens to the recipient
  for:
  - what
  - whose
- id: resolve-state
  source: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  file: contracts/CFHelpersStatev1.sol
  lines:
  - 406
  - 407
  has: string memory userId = usersByAddress[signer][clientId];
  says: the state resolves a signer by its current address in the reverse index
  for:
  - what
- id: rotate-state
  source: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  file: contracts/CFHelpersStatev1.sol
  lines:
  - 294
  - 316
  has: usersByAddress[newAddress][clientId] = rotatedUserId;
  says: rotateUser in the state points the member's id at a new address
  for:
  - action
  - evidence-2
  - what
- id: rotate-self
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  line: 541
  has: if (_recover(digest, currentKeySignature) != user.addr)
  says: the users helper rotates a member on a signature of its current key
  for:
  - action
  - evidence-2
  - justification
- id: rotate-admins
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  lines:
  - 545
  - 547
  has: uint256 required = stateContract.getActiveAdmins(clientId) > 1
  says: without the current key, active admins' signatures (two when there is more than one admin) rotate the member
  for:
  - evidence-2
  - justification
- id: rotate-call
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  line: 561
  has: return stateContract.rotateUser(clientId, userId, newAddress);
  says: the users helper's rotateUser writes the new address into the state
  for:
  - notes
- id: users-helper
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: helperContracts(string)(address)
  args:
  - users
  is: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  says: this users helper is the one the state accepts rotations from
  for:
  - action
  - evidence-2
- id: admins
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: getActiveAdmins(bytes32)(uint256)
  args:
  - '0x5ebe93265e2574c950adad9e9f3e7e7fdeaca3ed0a3a2e3b814bba12b1db2839'
  is: 2
  says: the client has two active admins
  for:
  - notes
- id: founder
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: getUser(bytes32,string)((address,string,bool,bool))
  args:
  - '0x5ebe93265e2574c950adad9e9f3e7e7fdeaca3ed0a3a2e3b814bba12b1db2839'
  - a7b4f8c2-d85b-4f01-9e19-6ad088847026
  is:
  - '0x0acd9ec17d6aa2edce77314bb6e164be5c929f15'
  - admin
  - true
  - true
  says: the founder is an active admin of the client
  for:
  - notes
- id: founder-code
  code: '0x0acd9ec17d6aa2edce77314bb6e164be5c929f15'
  is: empty
  says: the founder's account has no code
  for:
  - notes
- id: login
  source: '0x0d922f158392ba241a87eae907ce785f85154827'
  file: contracts/CFHelpersVaultTemplatev1_1.sol
  line: 50
  has: (address signer, ECDSA.RecoverError err,) = ECDSA.tryRecover(
  says: the vault's login check also recovers the admin with ECDSA only
  for:
  - notes
- id: team
  source: '0x0d922f158392ba241a87eae907ce785f85154827'
  file: contracts/CofundEIP712.sol
  line: 36
  has: string private constant _NAME = "Cofund";
  says: the verified source names its domain Cofund
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ce8635e5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CF helpers vault clone approves payouts only on ECDSA policy signatures (no ERC-1271); a signer is
    rotated with its current key (rotateUser) or by active admins through the users helper. PQ-17, INFORMATIONAL,
    liveness: one 2-of-2 USDC policy is active at the block, its signers are the two active admins without code.
    Kept as the author wrote it; the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSigners uses ECDSA.recover then state.resolvePolicySigner (CFHelpersVaultTemplatev1.sol:242-251); rotateUser by current key or admins (CFHelpersUsersv1.sol:541-561); 2 active admins"
  claims: "9d60887ae62886a4820b0c90c041346a9ec695d232ec6b11f5b8ac493ee47eb9"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and resolve re-read: payouts count only ECDSA policy signers resolved in the state, rotated by the current key or two admins; client wired, admins live, all checks matched"
  claims: "9d60887ae62886a4820b0c90c041346a9ec695d232ec6b11f5b8ac493ee47eb9"
related: []
---

## What happens

This Cofund vault pays out its client's tokens when enough policy signers approve with ECDSA signatures. A signer whose account takes real code stops counting until it is rotated to a new address; an EIP-7702 delegation keeps working.

## Evidence

- [_checkSigners](https://etherscan.io/address/0x0d922f158392ba241a87eae907ce785f85154827#code) recovers each policy signature with ECDSA and looks the address up in the shared state contract.
- [rotateUser](https://etherscan.io/address/0xdf6e2411c519bfd959472e0b90ab334d742f57af#code) replaces a member's address when its current key signs, or when one or two active admins sign.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of CFHelpersVaultTemplatev1_1, initialized for client 0x5ebe9326 (sha256 of its company name) and wired to the state contract 0xd59efc18. executeTransfer (line 270) and executeTransaction (line 355) call _checkSigners (line 235), which recovers each signature with ECDSA.recover (line 242) and asks state.resolvePolicySigner (line 246); the state resolves the address through its reverse index usersByAddress (state line 407), so a rotated address counts on every policy at once. The users helper registered in the state (0xdf6e2411) rotates a member: rotateUser (line 501) checks a signature of the new key, then either the current key's signature (line 541) or one admin signature, two when the client has more than one active admin (line 545), and calls state.rotateUser (line 561), which re-points the reverse index (state lines 294-316). Under EIP-8151 a signer whose account has real code recovers nothing, so its approvals stop counting until it is rotated; the self path then fails too, and only the admin path is left. The v1.1 login check (validLogin, v1_1 line 50) also uses ECDSA only, so an admin with real code can no longer log in through this vault. At the block the client has two active admins; its founder 0x0acd9ec1 is one of them, with no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 33 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers: _checkSigners calls only ECDSA.recover (lines 235-253); the vault's own isValidSignature answers for the vault's logins, it never asks a signer.
- Ruled out: an unused clone: clientId and state are set at the block, and the state's clientVaults for this client returns this address.
- Ruled out: a break with nobody migrating: ECDSA.recover forwards all gas to the precompile; the family's only replay (0x2d7cb700, another vault, through an ERC-4337 bundle) succeeds under EIP-8151 alone, and is not cited because the bundle also checks the user operation's signature.
- Ruled out: this address's latest transaction 0x1bbd288b goes to the ERC-4337 EntryPoint and creates this client through the users helper; it is no signed payout of this vault.
- Ruled out: other copies of the code (32 more clones) have their own clients and state; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: rotateUser (self-signed or admin-consensus, already documented) is the replacing setter; the mechanical pass's probed call was the vault's own signed executeTransfer path, not a setter. Holds.
