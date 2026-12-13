---
id: cfhelpersusersv1-df6e2411-entry-by-own-signature-only
format: 2
title: CFHelpersUsersv1 refuses founders and members whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Entry needs the entrant's own ECDSA signature; an account with real code can no longer create a client
  or take a seat.
category: migration-notice
pattern: PQ-21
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
action: Join or found the client before moving the account to real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: founder
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  line: 199
  has: if (_recover(digest, founderSignature) != founder)
  says: createClient refuses any signature that does not recover to the founder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invitee
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  line: 356
  has: if (_recover(digest, inviteeSignature) != invitee)
  says: addUser refuses any signature that does not recover to the invitee named in the call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no other scheme on the path
  for:
  - what
- id: emptyreverts
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  lines:
  - 610
  - 612
  has: if (err != ECDSA.RecoverError.NoError || signer == address(0)) { revert InvalidSignature(); }
  says: a recovery that comes back empty is refused as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no1271legacy
  bytecode: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
- id: newclient
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  line: 204
  has: return stateContract.newClient(clientId, adminId, founder, clientTier);
  says: createClient registers the client and its founder in the state contract
  for:
  - what
- id: add
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  lines:
  - 359
  - 361
  has: stateContract.addUser(
  says: the helper registers the member in the state contract through this call
  for:
  - what
- id: stateusers
  source: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  file: contracts/CFHelpersStatev1.sol
  lines:
  - 237
  - 238
  has: if (msg.sender != helperContracts["users"]) revert UnauthorizedCaller();
  says: the state contract seats a member only when the users helper calls it
  for:
  - evidence-3
- id: helperusers
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: helperContracts(string)(address)
  args:
  - users
  is: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  says: at the block the state contract's users helper is this address
  for:
  - evidence-3
- id: guard
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  lines:
  - 574
  - 577
  has: msg.sender != stateContract.helperContracts("sponsorGuard") && !stateContract.isCofundAdmin(msg.sender)
  says: the platform gate admits only the sponsor guard or a Cofund admin as caller
  for:
  - notes
- id: guardrevert
  call: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  data: '0x43a256a1b9f40e6671967dff2d785b0b48f75cda5d336bb86869d4be1a3a599b7f4e0e8e0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000014000000000000000000000000063d9ed7eac5994881d171e72a82f0cce53d26dd600000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000006b141a1500000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000000e76322d64656d6f2d7472657a6f72000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002466346662336238662d303538362d343634662d616265352d326136376334383066393832000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008425553494e455353000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002438343839613737352d303235392d346637652d613462642d373961396330613331303237000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041aacf399e0e00f7bddb58d58d7befd5cfb557e8c9c4f0babba20cc8ea229d3fb73d33d44728857085a946cff99ae5551cc140afacb1cf9c566a755e86ed1ca91a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xde6de7cb71ec5f7501c157a18b61a6cb249e27bd'
  reverts_with: '0x5c427cd9'
  says: a call from any other address reverts with UnauthorizedCaller (0x5c427cd9)
  for:
  - notes
- id: live
  call: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  data: '0x43a256a1b9f40e6671967dff2d785b0b48f75cda5d336bb86869d4be1a3a599b7f4e0e8e0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000014000000000000000000000000063d9ed7eac5994881d171e72a82f0cce53d26dd600000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000006b141a1500000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000000e76322d64656d6f2d7472657a6f72000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002466346662336238662d303538362d343634662d616265352d326136376334383066393832000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008425553494e455353000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002438343839613737352d303235392d346637652d613462642d373961396330613331303237000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041aacf399e0e00f7bddb58d58d7befd5cfb557e8c9c4f0babba20cc8ea229d3fb73d33d44728857085a946cff99ae5551cc140afacb1cf9c566a755e86ed1ca91a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb419abdfffdb6664017d04d91a7b1a4c31f5acea'
  at: 26356291
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the helper accepted this client creation from the sponsor guard one block before it was mined
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df6e2411, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CFHelpersUsersv1, verified. createClient (line 199) and addUser (355-356) accept only a signature
    that recovers to the founder or member named in the call, and _recover reverts on an empty answer (610-612);
    no ERC-1271 selector is in the runtime and no function registers its caller. The state contract seats members
    only through this helper (helperContracts("users") is this address at the block), so an account with real code
    cannot found a client or take a seat; nothing it already holds is lost. The admin signatures in addUser/removeUser/completeOnboarding/rotateUser
    are stored-key paths for the other row on this address. The study''s replay with code at the founder passes
    because the ERC-4337 EntryPoint caught the failed inner call, so the card does not cite it. PQ-21, INFORMATIONAL,
    confirmed; refuter agreed.'
- who: "reader-62"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified CFHelpersUsersv1: createClient and addUser accept only a signature recovering to the founder or member named, _recover reverts on an empty answer, no ERC-1271 selector, and no function registers its caller; the state contract seats members only through this helper. INFORMATIONAL PQ-21."
  claims: "f5c2dcf0f277ff516f45cc4844f6d9921e5ef453602b46b4ccc684fdb61650a6"
related: []
---

## What happens

This helper creates a client for a company and seats its members in a state contract. The founder and each new member must sign with ECDSA, and the recovered address must be the one named in the call. An account with real code recovers to nothing and cannot enter; an EIP-7702 delegation still signs.

## Evidence

- [createClient](https://etherscan.io/address/0xdf6e2411c519bfd959472e0b90ab334d742f57af#code) recovers the founder's signature and reverts unless the result is the founder named in the call.
- [addUser](https://etherscan.io/address/0xdf6e2411c519bfd959472e0b90ab334d742f57af#code) recovers the invitee's signature the same way; the code has no isValidSignature function for an account that could answer it.
- [The state contract](https://etherscan.io/address/0xd59efc1803fb72231db0b6a872a9c22d8a0102c0#readContract) seats a member only when the users helper calls it, and at the block that helper is this address.

## Reviewer notes

### Mechanism

createClient (contracts/CFHelpersUsersv1.sol 174-205) and addUser (299-364) both start with _requirePlatform (573-578), which admits only the state contract's sponsor guard or a Cofund admin. createClient recovers the founder's signature over the InviteUser digest and reverts unless it recovers to the founder argument (199-200). addUser recovers the authorising admin against the client's active admins (323-337), spends the authId, then requires the invitee's own signature over the same digest (356-357). _recover (602-614) is OpenZeppelin ECDSA.tryRecover, which calls the ecrecover precompile (ECDSA.sol 148) and reverts InvalidSignature when the precompile returns nothing (610-612); no isValidSignature call exists anywhere in the code. The state contract's newClient and addUser admit only helperContracts("users") (CFHelpersStatev1.sol 230-238, 455-462), which is this address at the block. Under EIP-8151 the precompile returns nothing for an account with real code, so a founder or member whose account takes real code cannot create a client or take a seat; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds neither isValidSignature selector, so a founder or a member with real code is never asked another way (no1271, no1271legacy).
- Ruled out: a direct call doing the same: both entry functions start with _requirePlatform, which admits only the sponsor guard or a Cofund admin; a call from any other address reverts UnauthorizedCaller (guard, guardrevert).
- Ruled out: a bypass through the state contract: its newClient and addUser admit only helperContracts("users"), this address at the block; setHelperContract is onlyGov, a team fix, not a path for a user (stateusers, helperusers).
- Ruled out: the admin signatures in addUser, removeUser, completeOnboarding and rotateUser: stored admin keys, a different issue on the same contract, not this card's entry path.
- Ruled out: an unused address: 333 transactions called it in the 90 days to the block, and a real client creation returns true one block before it was mined (live).
- Ruled out: the tight replay 0x85d28dbdd30d7b035dcdd7d6ccd1e9c968e73fc3420871ef691661716aeb1dfa: it succeeds today and under EIP-8151 (276,712 and 294,490 gas against a 339,502 limit), so nothing here fails on activation day and this is not a gas finding.
- Ruled out: the replay of 0x8595538dd5a9f8bdebbf118889b5d75242d63873c27d7e55c09e6761754c9609 with code at the founder: the dossier records the bundle as succeeded, but its gas falls from 495,355 to 168,029, so the ERC-4337 EntryPoint caught a failed inner call; the helper's createClient is what reverts and I did not cite it.
- Ruled out: the founder's and member's keys are the users' own, so the action is addressed to them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
