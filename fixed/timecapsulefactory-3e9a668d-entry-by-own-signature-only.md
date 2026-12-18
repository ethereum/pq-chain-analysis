---
id: timecapsulefactory-3e9a668d-entry-by-own-signature-only
format: 2
title: TimeCapsule recovery addresses with real code can no longer be confirmed
status: confirmed
severity: INFORMATIONAL
justification: Only a recovery address with real code can't be confirmed; recovery by a confirmed one is a direct call.
category: migration-notice
pattern: PQ-21
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x3e9a668d590b92256bb8d926b147f310791b2b1e"
  name: "TimeCapsuleFactory"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3e9a668d590b92256bb8d926b147f310791b2b1e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Confirm a vault's recovery address before that address's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x3e9a668d590b92256bb8d926b147f310791b2b1e'
  file: TimeCapsuleFactory.sol
  line: 304
  has: signerAddress = ecrecover(_messageHash, v, r, s);
  says: the factory recovers a signer with ecrecover
  for: [what, evidence-1, justification]
- id: match
  source: '0x3e9a668d590b92256bb8d926b147f310791b2b1e'
  file: TimeCapsuleFactory.sol
  line: 351
  has: keccak256(abi.encodePacked(signerAddress)) == _recoveryAddressHash,
  says: the recovered signer must be the recovery address itself
  for: [what, evidence-1, justification, action]
- id: entry
  source: '0x3e9a668d590b92256bb8d926b147f310791b2b1e'
  file: TimeCapsuleFactory.sol
  line: 374
  has: function validateRecoveryAddressHash(
  says: confirming a recovery address goes through this function
  for: [what, evidence-1]
- id: validated
  source: '0x3e9a668d590b92256bb8d926b147f310791b2b1e'
  file: TimeCapsuleFactory.sol
  line: 417
  has: return hashCapsuleAddresses[_recoveryAddressHash] == _owner;
  says: an address counts as confirmed only once that signed confirmation has been recorded
  for: [what]
- id: no-1271
  bytecode: '0x3e9a668d590b92256bb8d926b147f310791b2b1e'
  has: 1626ba7e
  absent: true
  says: the factory never asks a recovery address with code through ERC-1271
  for: [what, justification]
- id: recover-direct
  source: '0x5fe3543f96c7aa1a85d82206ccedc80dc2722d00'
  file: TimeCapsule.sol
  line: 1229
  has: address _newOwner = msg.sender;
  says: recovery itself is a call by the recovery address, with no signature
  for: [justification]
- id: recover-match
  source: '0x3e9a668d590b92256bb8d926b147f310791b2b1e'
  file: TimeCapsuleFactory.sol
  line: 434
  has: capsules[_oldOwner].recoveryAddressHash == keccak256(abi.encodePacked(_newOwner)),
  says: the factory hands the vault to the caller whose address matches the stored recovery hash
  for: [justification]
- id: panic-needs-confirmed
  source: '0x5fe3543f96c7aa1a85d82206ccedc80dc2722d00'
  file: TimeCapsule.sol
  line: 1183
  has: _capsuleFactory.isRecoveryHashValidated(owner) == true,
  says: a vault can enter its panic state, from which its recovery address recovers it, only once that address is confirmed
  for: [what]
- id: in-use
  tx: '0xbb8d52dfb07d5d1e8af4bf35973d0fac7d5d9acedbea09f4b1c45facf72ed519'
  to: '0x5ef87aa094f178d581048079eef1b335bcbb3ef1'
  ok: true
  says: a vault confirmed its recovery address through the factory at block 26,329,907
  for: [evidence-2]
- id: deployed
  nonce: '0x3e9a668d590b92256bb8d926b147f310791b2b1e'
  is: 334
  says: the factory has created 333 contracts
  for: [what]
- id: impl
  storage: '0x3e9a668d590b92256bb8d926b147f310791b2b1e'
  slot: '0x4'
  is: '0x0000000000000000000000005fe3543f96c7aa1a85d82206ccedc80dc2722d00'
  says: the vault code the factory clones is TimeCapsule 0x5fe3543f
  for: [what, evidence-2]
sources:
- who: "parithosh:01a257ba-645f (Claude), lead from casparschwa's reader-38 refuter on #998"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover, match, entry and no-1271 show a recovery address is confirmed only by its own ECDSA signature; recover-direct and recover-match show recovery itself needs none"
  claims: "32bcb542a15d99cbd44cd740a55295ce20a1b31c6695f889fcbd17f470f765e3"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmation is set only in _validateRecoveryAddressHash via ecrecover (factory 304, 351, 360), no 1271; panic needs it (TimeCapsule 1183); recovery is a direct call (1229, factory 434)"
  claims: "f8fe1c569c195a0b635067c582959dc3e52bb31dc671cf5252acb90167e923b8"
related:
- timecapsule-e7903d2b-signed-shortcut-lost
---

## What happens

This factory confirms a vault's recovery address only by that address's own ECDSA signature, and a vault can enter its panic recovery only once its address is confirmed. An address with real code can no longer be confirmed; an EIP-7702 delegation still can. Recovery itself is a direct call.

## Evidence

- [validateRecoveryAddressHash](https://etherscan.io/address/0x3e9a668d590b92256bb8d926b147f310791b2b1e#code) recovers the signer with ecrecover and requires it to be the recovery address, with no ERC-1271 path.
- Vaults [running this code](https://etherscan.io/address/0x5fe3543f96c7aa1a85d82206ccedc80dc2722d00#code) still [confirm recovery addresses](https://etherscan.io/tx/0xbb8d52dfb07d5d1e8af4bf35973d0fac7d5d9acedbea09f4b1c45facf72ed519) through the factory.

## Reviewer notes

### Mechanism

The factory (verified, TimeCapsuleFactory.sol) clones TimeCapsule 0x5fe3543f (slot 4) for each owner. A vault forwards validateRecoveryAddressHash(owner, hash, signature) to the factory, which only the owner's vault may call. The factory recovers the signer of a personal-sign message with ecrecover (line 304) and requires keccak256(signer) to equal the hash (line 351), then records the confirmation, which isRecoveryHashValidated reads (line 417). There is no ERC-1271 path and no direct confirmation by the recovery address. A vault's panic, the step before recoverVault, requires the address to be confirmed (TimeCapsule.sol line 1183); recoverExpiredVault does not. Recovery itself (recoverVault, recoverExpiredVault) is a call by the recovery address (TimeCapsule.sol line 1229), matched against the stored hash (factory line 434), with no signature.

### Checks

- eth_getCode at block 26,438,999: 4,143 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,438,999: no answer; founder (slot 3) is used only for promotional capsules
- Sourcify/Blockscout for 0x3e9a668d590b92256bb8d926b147f310791b2b1e: verified, name TimeCapsuleFactory; the vault code 0x5fe3543f is verified as TimeCapsule
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0; the vaults hold the funds (the largest about 0.05 ETH, from XATU balance diffs, a lead)
- XATU traces (a lead, not a check): 334 vaults created; validateRecoveryAddressHash called 24 times by 14 vaults, last at block 26,329,907; recoverOwnership called twice
- ruled out: ERC-1271 (selector absent), a direct confirmation by the recovery address (none in either contract)

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-10: judged for #1215 from the verified source of the factory and of TimeCapsule 0x5fe3543f; lead from casparschwa's reader-38 refuter on #998.
- 2026-12-10: reviewed for #1234: re-read the factory and vault source; What happens now says confirmation gates the vault's panic recovery; confirmed.
