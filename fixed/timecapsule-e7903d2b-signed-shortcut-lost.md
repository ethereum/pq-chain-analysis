---
id: timecapsule-e7903d2b-signed-shortcut-lost
format: 2
title: TimeCapsule vault's signed panic stops if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the owner's signed panic is lost if its account takes real code; a direct panic() does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7903d2bbbb552ee9cf3c116b37790b834924ab8'
  name: TimeCapsule
  code: verified
  code_url: https://etherscan.io/address/0x5fe3543f96c7aa1a85d82206ccedc80dc2722d00#code
  proxy_of: '0x5fe3543f96c7aa1a85d82206ccedc80dc2722d00'
  copies: 335
  family: 24526f32cc0a417aa950f0e4686fa7dc
  upgradeable: 'no'
  admin: '0xe5b1ba172caa71a0d47997527524c4dbefeacf5a'
value:
  usd: 90
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell vault owners a signed panic stops counting once their account takes real code; panic() by a direct
  call does the same.
evidence_level: source
checks:
- id: panic-signed
  source: '0x5fe3543f96c7aa1a85d82206ccedc80dc2722d00'
  file: TimeCapsule.sol
  lines:
  - 1207
  - 1215
  has: require(signerAddress == owner, "Invalid signature");
  says: panic(bytes) is open to any caller and requires the recovered signer to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x5fe3543f96c7aa1a85d82206ccedc80dc2722d00'
  file: TimeCapsule.sol
  line: 1145
  has: signerAddress = ecrecover(_messageHash, v, r, s);
  says: the signer is recovered with ECDSA through the precompile, with no ERC-1271 alternative
  for:
  - evidence-1
  - justification
  - what
- id: message
  source: '0x5fe3543f96c7aa1a85d82206ccedc80dc2722d00'
  file: TimeCapsule.sol
  line: 244
  has: VAULT_RECOVERY_AUTHORIZATION="VAULT RECOVERY AUTHORIZATION"
  says: the signed message is a fixed text
  for:
  - what
- id: panic-direct
  source: '0x5fe3543f96c7aa1a85d82206ccedc80dc2722d00'
  file: TimeCapsule.sol
  lines:
  - 1197
  - 1199
  has: function panic() public _onlyCapsuleOwner {
  says: the owner can put the vault into panic by a direct call without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: panic-guard
  source: '0x5fe3543f96c7aa1a85d82206ccedc80dc2722d00'
  file: TimeCapsule.sol
  lines:
  - 1182
  - 1185
  has: _capsuleFactory.isRecoveryHashValidated(owner) == true,
  says: panic in either form needs a validated recovery address
  for:
  - action
  - justification
  - what
- id: pays-owner
  source: '0x5fe3543f96c7aa1a85d82206ccedc80dc2722d00'
  file: TimeCapsule.sol
  lines:
  - 1090
  - 1093
  has: _transferNative( owner, withdrawalAmount )
  says: 'withdrawals pay the vault''s owner: the funds are the owner''s own'
  for:
  - whose
- id: owner
  call: '0xe7903d2bbbb552ee9cf3c116b37790b834924ab8'
  fn: owner()(address)
  is: '0xe5b1ba172caa71a0d47997527524c4dbefeacf5a'
  says: the vault's owner at the block
  for:
  - evidence-2
  - whose
- id: owner-code
  code: '0xe5b1ba172caa71a0d47997527524c4dbefeacf5a'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
- id: owner-live
  nonce: '0xe5b1ba172caa71a0d47997527524c4dbefeacf5a'
  min: 33
  says: the owner has sent transactions
  for:
  - evidence-2
- id: status
  call: '0xe7903d2bbbb552ee9cf3c116b37790b834924ab8'
  fn: vaultStatus()(uint8)
  is: 0
  says: the vault is in its normal state, not panicked or recovered
  for:
  - evidence-2
- id: validated
  call: '0xe7903d2bbbb552ee9cf3c116b37790b834924ab8'
  fn: isRecoveryHashValidated()(bool)
  is: false
  says: no recovery address is validated for this vault's owner
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe7903d2bbbb552ee9cf3c116b37790b834924ab8'
  is: 49950050000000000
  says: the vault holds about 0.05 ETH
  for:
  - whose
- id: recover
  source: '0x5fe3543f96c7aa1a85d82206ccedc80dc2722d00'
  file: TimeCapsule.sol
  lines:
  - 1265
  - 1272
  has: require(_vaultStatus == VaultStatus.PANIC, "Forbidden");
  says: after panic, recoverVault passes ownership to the caller that the factory accepts as the recovery address
  for:
  - what
- id: validate-fn
  source: '0x5fe3543f96c7aa1a85d82206ccedc80dc2722d00'
  file: TimeCapsule.sol
  lines:
  - 458
  - 471
  has: function validateRecoveryAddressHash(
  says: the owner validates a recovery address through the factory
  for:
  - notes
- id: r-panic-direct-reverts
  call: '0xe7903d2bbbb552ee9cf3c116b37790b834924ab8'
  fn: panic()()
  from: '0xe5b1ba172caa71a0d47997527524c4dbefeacf5a'
  reverts_with: No recovery address
  says: the owner's direct panic() reverts at the block
  for:
  - what
- id: r-factory-slot
  storage: '0xe7903d2bbbb552ee9cf3c116b37790b834924ab8'
  slot: 1
  is: '0x0000000000000000000000003e9a668d590b92256bb8d926b147f310791b2b1e'
  says: the vault's factory (_capsuleFactory) is 0x3e9a668d...
  for:
  - notes
- id: r-factory-confirm
  bytecode: '0x3e9a668d590b92256bb8d926b147f310791b2b1e'
  has: 434f4e4649524d494e47205245434f564552592041444452455353
  says: the factory signs-checks the text 'CONFIRMING RECOVERY ADDRESS'
  for:
  - notes
- id: r-factory-invalid
  bytecode: '0x3e9a668d590b92256bb8d926b147f310791b2b1e'
  has: 457468657265756d205369676e6564204d657373616765
  says: the factory builds a personal_sign hash for its own ecrecover
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e7903d2b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the owner cannot validate a recovery address alone; the factory requires the recovery
    address''s own ECDSA signature of ''CONFIRMING RECOVERY ADDRESS'', which also fails if that account takes real
    code, leaving panic shut for good; action: ''they can call panic() directly'' is false at the block (panic()
    from the owner reverts ''No recovery address''); it should say to validate a recovery address with the recovery
    key''s signature before either account takes code (the card was edited after this answer)'
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TimeCapsule vault clone (implementation 0x5fe3543f..., verified): panic(bytes) lets anyone submit
    the owner''s ECDSA-signed panic message, with no ERC-1271 path; panic() does the same by the owner''s direct
    call. An owner whose account takes real code loses only the signed message: PQ-19, INFORMATIONAL (was LOW).
    Withdrawals and recovery take no signature here. Refuter objections, resolved by me: (1) what-3 said the owner
    alone can open panic by validating a recovery address; the factory 0x3e9a...2b1e checks a personal_sign confirmation
    that by the refuter''s disassembly is the recovery address''s own, and both panic paths revert today (''No recovery
    address''). Rewrote what-3 as the state at the block with the refuter''s revert check, and moved the factory
    point to ruled_out as the factory''s own path. (2) the action said the owner can call panic() now, which reverts
    today; reworded to say panic() by a direct call does the same, without claiming it is open. Refuter''s answer
    kept as refute-before-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: panic(bytes) requires ecrecover (TimeCapsule.sol:1145) to equal the owner (lines 1207-1215), and panic() (line 1197) does the same act by the owner's direct call"
  claims: "beb18d739fc46e90b21c90bdc8ec63323f944f89ad90a291ff8c3c66860f7e06"
related: []
---

## What happens

Anyone can submit the owner's ECDSA-signed panic message, so the vault's recovery address takes over. If the owner's account takes real code, the message fails; a direct panic() still works. Both are shut today: no recovery address is validated, so even a direct panic() reverts.

## Evidence

- [panic(bytes)](https://etherscan.io/address/0x5fe3543f96c7aa1a85d82206ccedc80dc2722d00#code) recovers the signer with ecrecover and requires it to be the owner; panic() takes the owner's direct call.
- The [vault](https://etherscan.io/address/0xe7903d2bbbb552ee9cf3c116b37790b834924ab8) has an owner without code and is in its normal state, with no recovery address validated.

## Reviewer notes

### Mechanism

The address is a minimal clone of the TimeCapsule code at 0x5fe3...2d00. panic(bytes) (lines 1207-1215) hashes the fixed text 'VAULT RECOVERY AUTHORIZATION' as an Ethereum signed message, recovers the signer with ecrecover (line 1145) and requires it to equal the stored owner; anyone may submit it. panic() (line 1197) does the same for a direct call from the owner (_onlyCapsuleOwner compares msg.sender with owner, so an owner with code still passes). Both call _panic (lines 1177-1190), which requires the vault to be NOMINAL and the factory to report a validated recovery address hash for the owner, then sets PANIC; recoverVault then lets the recovery address take ownership. Under EIP-8151 an owner whose account has real code makes ecrecover return no address, so only the signed path is lost. At the block the owner is an account without code that has sent 33 transactions, the vault is NOMINAL and the factory reports no validated recovery hash, so neither panic path can run until the owner validates one through validateRecoveryAddressHash (owner only, lines 458-471).

### Checks

- Header facts: this address alone, at block 26,438,999; 335 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: panic(bytes) has none (lines 1207-1215), but panic() covers the same act by a direct call.
- Ruled out: a signature that another party relied on and that is checked later: the panic message only lets someone else trigger the owner's own panic, and the owner can trigger it directly, so migrating takes nothing from that party.
- Ruled out: a fault under EIP-8151 with nobody migrating: no gas amount is fixed for the recovery (ecrecover is called with all gas), and the dossier lists no replays.
- Ruled out: funds locked: withdrawals (initiateWithdrawal, sendWithdrawal) and recovery (recoverVault, recoverExpiredVault) take no signature here.
- Ruled out: other copies of this code (335 addresses in the family) are not described here; this card covers this initialized vault only.
- Ruled out: validating a recovery address: it goes through the factory 0x3e9a...2b1e (slot 1), whose unverified code checks a personal_sign message 'CONFIRMING RECOVERY ADDRESS'; by the refuter's disassembly it requires the recovery address's own signature, which would also stop counting if that account took real code. That is the factory's own path, outside this card, and has no row yet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
