---
id: cfhelpersvaulttemplatev1-b6e5f83b-rotate-signer-before-migrating
format: 2
title: Vault signers must rotate keys before their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; the signer can first swap its key through rotateUser.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6e5f83b3d53d2c1e98d1e9d077def565e9347df'
  name: CFHelpersVaultTemplatev1
  code: verified
  code_url: https://etherscan.io/address/0xa28f993c2503ee4b211cdb02a7e10511fc93cd7a#code
  proxy_of: '0xa28f993c2503ee4b211cdb02a7e10511fc93cd7a'
  copies: 91
  family: 43f84b412393dd2bf6f93f75bcf899d5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Rotate each signer's key to a new address with rotateUser before that signer's account moves to real code.
evidence_level: source
checks:
- id: threshold
  source: '0xa28f993c2503ee4b211cdb02a7e10511fc93cd7a'
  file: contracts/CFHelpersVaultTemplatev1.sol
  line: 294
  has: if (signatures.length < p.threshold) revert ThresholdNotMet();
  says: a transfer needs at least the policy threshold of signatures
  for:
  - what
- id: ecdsa
  source: '0xa28f993c2503ee4b211cdb02a7e10511fc93cd7a'
  file: contracts/CFHelpersVaultTemplatev1.sol
  line: 242
  has: address signer = ECDSA.recover(digest, signatures[i]);
  says: each signature is recovered with ECDSA, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: resolve-vault
  source: '0xa28f993c2503ee4b211cdb02a7e10511fc93cd7a'
  file: contracts/CFHelpersVaultTemplatev1.sol
  lines:
  - 246
  - 250
  has: state.resolvePolicySigner(
  says: the recovered address is resolved through the state contract and refused if not ok
  for:
  - evidence-1
  - what
- id: resolve-state
  source: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  file: contracts/CFHelpersStatev1.sol
  lines:
  - 407
  - 411
  has: string memory userId = usersByAddress[signer][clientId];
  says: resolvePolicySigner looks the recovered address up in the active user list
  for:
  - evidence-1
  - what
- id: signer-live
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: usersByAddress(address,bytes32)(string)
  args:
  - '0xd1923dbb7f1881659bd892391f99c4aeb54bdffb'
  - '0xbdce626cd2bdc01c2a4bba6763020aacded71a507a588ff8b8dc4f31999193ed'
  is: 7c2f9fde-5c45-402a-9e8b-b9f03ba06383
  says: a plain account that signed for this vault is a mapped user of its client
  for:
  - what
- id: rotate-self
  source: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  file: contracts/CFHelpersUsersv1.sol
  line: 541
  has: if (_recover(digest, currentKeySignature) != user.addr)
  says: a member rotates its address by signing with its current key
  for:
  - action
  - evidence-2
  - justification
- id: rotate-state
  source: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  file: contracts/CFHelpersStatev1.sol
  line: 316
  has: rotatedUser.addr = newAddress;
  says: rotateUser replaces the stored address of the user
  for:
  - action
  - evidence-2
  - justification
- id: users-helper
  call: '0xd59efc1803fb72231db0b6a872a9c22d8a0102c0'
  fn: helperContracts(string)(address)
  args:
  - users
  is: '0xdf6e2411c519bfd959472e0b90ab334d742f57af'
  says: the contract with the rotateUser function is the one the state contract accepts as its users contract
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6e5f83b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Vault signers must rotate keys before their account takes real code. This vault pays out or calls
    a wrapper when at least the policy''s threshold of signers sign with ECDSA. Each signer''s address must be an
    active user of the client''s state contract. A signer whose account takes real code stops counting; an EIP-7702
    delegation keeps working. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose
    None. Refuter: agree. Idleness sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSigners recovers each signature with ECDSA.recover (line 242) and resolves it via the state contract; rotateUser lets signers swap keys, as the source checks show."
  claims: "fdde93a4ff670845f3de24f537d143c2645def05c79230c050c990a9462eb36d"
related: []
---

## What happens

This vault pays out or calls a wrapper when at least the policy's threshold of signers sign with ECDSA. Each signer's address must be an active user of the client's state contract. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [_checkSigners](https://etherscan.io/address/0xa28f993c2503ee4b211cdb02a7e10511fc93cd7a#code) recovers each signature with ECDSA and asks the state contract if that address is an active user on the policy.
- [rotateUser](https://etherscan.io/address/0xdf6e2411c519bfd959472e0b90ab334d742f57af#code) swaps a member's address when the member's current key and the new key both sign.

## Reviewer notes

### Mechanism

executeTransfer and executeTransaction (CFHelpersVaultTemplatev1.sol) require at least the policy threshold of signatures, then _checkSigners recovers each with OpenZeppelin ECDSA.recover (no ERC-1271 path), requires ascending addresses and asks the state contract's resolvePolicySigner, which maps the address to an active user listed on the policy. The state contract's rotateUser, callable only by the registered users contract, replaces a user's address. The users contract's rotateUser accepts the member's current-key signature plus the new key's signature (self path); without the current key an admin-consensus path exists (one active admin, or two when the client has several), whose signatures are ECDSA too. After a signer's account takes real code, ecrecover returns nothing for it, so its signatures stop counting until rotated. This vault is a clone of the template; the state read at the block shows its signers are plain accounts.

### Checks

- Header facts: this address alone, at block 26,438,999; 91 addresses run this code.
- Ruled out: ERC-1271: _checkSigners calls ECDSA.recover only, no signer-code branch (lines 235-250).
- Ruled out: Other copies of the template (91 share its code) are not covered by this card; each has its own state contract wiring and clientId.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: same family as cfhelpersvaulttemplatev1-1-ce8635e5; rotateUser is the replacing setter, already documented. Holds.
