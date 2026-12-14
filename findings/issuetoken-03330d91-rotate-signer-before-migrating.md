---
id: issuetoken-03330d91-rotate-signer-before-migrating
format: 2
title: Replace the registrar keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a registrar's account takes real code, and the platform key can replace a registrar
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  name: IssueToken
  code: verified
  code_url: https://etherscan.io/address/0x03330d9180dd9d670318e76c1c976c7aac57ac82#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Before a registrar's account takes real code, add a replacement registrar key in the controller; registrars
  can whitelist users directly.
evidence_level: source
checks:
- id: recover
  source: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  file: contracts/IssueToken.sol
  line: 1406
  has: return ecrecover(hash, v, r, s);
  says: recoverSigner returns the ecrecover precompile's answer
  for:
  - evidence-1
  - what
- id: recover-call
  source: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  file: contracts/IssueToken.sol
  line: 1340
  has: recoveredSigner = recoverSigner(ethSignedMessageHash, registrarSignedMessage);
  says: whitelistUserWithRegKey recovers the registrar's signature
  for:
  - what
- id: compare
  source: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  file: contracts/IssueToken.sol
  lines:
  - 1344
  - 1350
  has: KECCAK_REGISTRAR, recoveredSigner
  says: the recovered address must be a Registrar or ThirdPartyRegistrar of the controller, else NotRegistrar
  for:
  - evidence-1
  - justification
  - what
- id: controller
  source: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  file: contracts/IssueToken.sol
  lines:
  - 511
  - 513
  has: IController(peerTreasuryController).isOfficialDoubleEntityFast(t1, a1, t2, a2, isAnd)
  says: the check is a call to the token's controller
  for:
  - what
- id: immutable
  source: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  file: contracts/ExecutivePeerTreasury.sol
  line: 204
  has: address public immutable peerTreasuryController;
  says: the controller address is fixed at deployment
  for:
  - notes
- id: open
  source: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  file: contracts/IssueToken.sol
  line: 1306
  has: function whitelistUserWithRegKey(address user, bool isUS, bytes calldata registrarSignedMessage,  string
    calldata registrationNote, uint64 expiry) external returns (address recoveredSigner) {
  says: the signed whitelisting function is external and has no activation or gating guard
  for:
  - notes
- id: direct
  source: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  file: contracts/IssueToken.sol
  lines:
  - 1126
  - 1143
  has: KECCAK_REGISTRAR, msg.sender
  says: a registrar can add whitelist entries itself by direct call
  for:
  - action
- id: no-1271
  bytecode: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: reg-a
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  fn: isOfficialEntityFast(bytes32,address)(bool)
  args:
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: 'true'
  says: the controller lists 0xEAD140AF0ec3de7D47C18efc17b1B1e479f2326c as a Registrar at the block
  for:
  - evidence-2
- id: reg-b
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  fn: isOfficialEntityFast(bytes32,address)(bool)
  args:
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  - '0x60c45e6db8d82a660cac6de8c90c603b1b174023'
  is: 'true'
  says: the controller lists 0x60C45e6db8d82A660caC6de8c90c603b1B174023 as a Registrar at the block
  for:
  - evidence-2
- id: reg-count
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  fn: getEntityCount(bytes32)(uint256)
  args:
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  is: 2
  says: two registrars are registered on the controller
  for:
  - notes
- id: reg-a-code
  code: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: empty
  says: 'that registrar''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: reg-b-code
  code: '0x60c45e6db8d82a660cac6de8c90c603b1b174023'
  is: empty
  says: 'the second registrar''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: add
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  fn: addOfficialEntity(string,address,string,string)(bool)
  args:
  - Registrar
  - '0x0000000000000000000000000000000000000001'
  - check
  - check
  from: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: 'true'
  says: the platform key the controller lists as US Fintech LLC can add a registrar (a simulated call)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  fn: removeOfficialEntity(string,address)(bool)
  args:
  - Registrar
  - '0x60c45e6db8d82a660cac6de8c90c603b1b174023'
  from: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: 'true'
  says: the same key can remove a registrar, so a registrar key can be replaced
  for:
  - action
  - evidence-2
  - justification
  - what
- id: inactive
  call: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  fn: isActivated()(bool)
  is: 'false'
  says: the token is not activated at the block
  for:
  - evidence-3
  - what
- id: fee
  call: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  fn: getTotalActivationFee()(uint256)
  is: 0
  says: the activation fee is zero
  for:
  - notes
- id: dm
  call: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  fn: distributionManager()(address)
  is: '0xeC8805Aa5e6f83fe9B97113DF871baf0b51E2a68'
  says: a distribution manager is set, so the activation call does not revert on it
  for:
  - notes
- id: activate
  source: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  file: contracts/IssueToken.sol
  lines:
  - 1629
  - 1634
  has: isActivated = true;
  says: with a zero fee the activation call sets the token active for anyone who sends it
  for:
  - notes
- id: wl-count
  call: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  fn: getWhitelistedUserCount()(uint256)
  is: 0
  says: no user is whitelisted at the block
  for:
  - evidence-3
- id: gating
  call: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  fn: gatingActive()(bool)
  is: 'true'
  says: 'gating is on: a whitelisted receiver is what the transfer check lets through'
  for:
  - notes
- id: gate
  source: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  file: contracts/IssueToken.sol
  line: 727
  has: return whitelistedUsers[user].length > 0 && !isUserRestricted[user];
  says: the whitelist entry is what the gating check reads
  for:
  - notes
- id: supply
  call: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  fn: totalSupply()(uint256)
  is: 210000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - notes
- id: held
  call: '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  fn: balanceOf(address)(uint256)
  args:
  - '0x03330d9180dd9d670318e76c1c976c7aac57ac82'
  is: 210000000000000000000000000
  says: the whole supply sits at the token itself
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-03330d91, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: IssueToken''s whitelistUserWithRegKey takes a registrar''s ECDSA signature and checks it against
    the registrar set in its treasury controller; the platform''s two registrar keys are codeless EOAs, and the
    controller''s Super key can add or remove an entity, so a registrar can be replaced. INFORMATIONAL, PQ-17: nothing
    fails unless a registrar''s account takes real code, and it can be rotated first; the registrar can also whitelist
    users itself with addWhitelistedUsers, so nothing is locked. The token is not activated and has no whitelisted
    users at the block, but anyone can activate it at zero fee, so the signed path opens with the token. The inherited
    ERC-20 permit is a separate notice, named in the notes rather than folded in. Refuter agreed with no objection.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistUserWithRegKey recovers the signer with ecrecover and accepts only an address the treasury controller lists as a registrar; the platform's key can add or remove a registrar. The token is not activated and no user is whitelisted at the block. PQ-17 and INFORMATIONAL fit; a registrar can also whitelist directly, so nothing is locked."
  claims: "11eece2301292a81ce1c102872e9b125b41c8380942da2b4ef707174ffda34dc"
related: []
---

## What happens

Self-registration needs an ECDSA signature recovering to a registrar the controller lists. A registrar whose account takes real code recovers nothing, so the call reverts; an EIP-7702 delegation still works. The platform's admin key can replace a registrar; the token is not activated at the block.

## Evidence

- [whitelistUserWithRegKey](https://etherscan.io/address/0x03330d9180dd9d670318e76c1c976c7aac57ac82#code) recovers the signer with ecrecover and accepts only an address the controller lists as a registrar.
- [The controller](https://etherscan.io/address/0x13eafb2eb779772C7103F211D15eE4160D69A5f4#code) lists two registrars, and a call from the platform key adds or removes one.
- [The token](https://etherscan.io/address/0x03330d9180dd9d670318e76c1c976c7aac57ac82#code) is not activated and no user is whitelisted at the block.

## Reviewer notes

### Mechanism

whitelistUserWithRegKey (contracts/IssueToken.sol line 1306) is external with no activation or gating guard. It rebuilds a message bound to the user, this token, isUS, expiry and the note hash (lines 1328-1334), recovers the signer with recoverSigner (line 1340), which returns the ecrecover precompile's answer (line 1406), and accepts it only when _ctrlDouble(KECCAK_REGISTRAR, recoveredSigner, KECCAK_THIRD_PARTY_REGISTRAR, recoveredSigner, false) holds (lines 1344-1350), else reverts NotRegistrar. _ctrlDouble (lines 511-513) calls isOfficialDoubleEntityFast on peerTreasuryController, immutable from the constructor (ExecutivePeerTreasury.sol line 204). At block 26,438,999 that controller is 0x13eafb2eb779772C7103F211D15eE4160D69A5f4 and lists two registrars, 0xEAD140AF0ec3de7D47C18efc17b1B1e479f2326c and 0x60C45e6db8d82A660caC6de8c90c603b1B174023, both without code. Simulated calls from 0xEAD1... to addOfficialEntity("Registrar", ...) and removeOfficialEntity("Registrar", 0x60C4...) return true, so the set is replaceable by a function. Under EIP-8151 ecrecover returns nothing for an account with real code, so a registrar that takes real code fails the comparison. A registrar can still add users itself through addWhitelistedUsers (lines 1126-1143). At the block the token is not activated, no user is whitelisted and the whole supply sits at the token; anyone can activate it, the fee being zero (lines 1629-1634).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a registrar with code: neither isValidSignature selector is in the code, and recoverSigner has no branch (lines 1392-1406).
- Ruled out: a key unset or already a contract: two registrars are listed at the block, both without code (0x60C4... never sent a transaction), so a live key signs here today.
- Ruled out: the signed path closed for good: whitelistUserWithRegKey has no activation guard (line 1306) and anyone can activate the token (fee zero, distributionManager set, lines 1629-1634).
- Ruled out: the same act by a direct call: a registrar can whitelist a user itself through addWhitelistedUsers (lines 1126-1143); the user's self-registration with that signature still fails once the account takes real code, so the key still has to be replaced; nothing is locked.
- Ruled out: the inherited ERC-20 permit is a separate signed shortcut beside a direct approve: its own notice, not folded here (another IssueToken deployment holds that card).
- Ruled out: privatePermissionedTransferBypassesMinPrice (lines 1048-1067) has the recipient's signature checked inside IssueTokenTimeLock, another contract.
- Ruled out: nothing fails with nobody migrating: no replay or traced recovery is on record, recoverSigner calls ecrecover directly with no fixed gas (line 1406), and the token is not activated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
