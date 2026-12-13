---
id: socialrecoverymodule-4aa5bf7d-signed-shortcut-lost
format: 2
title: A guardian whose account takes real code loses its relayed signature
status: confirmed
severity: INFORMATIONAL
justification: The relayed signature stops only if the new code does not answer ERC-1271; the guardian's own call
  still confirms.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  name: SocialRecoveryModule
  code: verified
  code_url: https://etherscan.io/address/0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897#code
  copies: 6
  family: fbdd8ec484999cbb36135364fe68454f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell guardians to confirm recoveries by calling the module themselves once their account takes real code,
  or give the new code ERC-1271.
evidence_level: source
checks:
- id: sigcheck
  source: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  file: candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol
  line: 116
  has: require(SignatureChecker.isValidSignatureNow(_signer, _signHash, _signature)
  says: a guardian's signature is checked through the SignatureChecker library
  for:
  - evidence-1
- id: isguardian
  source: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  file: candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol
  line: 115
  has: 'require(isGuardian(_wallet, _signer), "SM: Signer not a guardian");'
  says: the signer must be a guardian of the wallet
  for:
  - notes
- id: version
  source: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v4.9.0)
  says: the SignatureChecker library is version 4.9.0
  for:
  - evidence-1
- id: ecdsa-first
  source: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 25
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);
  says: the check tries an ECDSA recovery first
  for:
  - evidence-1
- id: fallback
  source: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 26
  - 28
  has: isValidERC1271SignatureNow(signer, hash, signature);
  says: when the recovery does not give the signer, the library asks the signer's ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: staticcall
  source: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 43
  has: signer.staticcall(
  says: the ERC-1271 answer is read from the signer's own account
  for:
  - what
- id: zero
  source: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that gives no address is an error, so the ERC-1271 branch runs
  for:
  - what
- id: sel1271
  bytecode: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  has: 1626ba7e
  says: the deployed runtime code holds the ERC-1271 selector, so the fallback is compiled in
  for:
  - what
- id: relayed
  source: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  file: candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol
  lines:
  - 170
  - 181
  has: validateGuardianSignature(_wallet, recoveryHash, value.signer, value.signature);
  says: multiConfirmRecovery checks each guardian signature that anyone relays
  for:
  - what
- id: direct
  source: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  file: candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol
  line: 129
  has: 'require(isGuardian(_wallet, msg.sender), "SM: sender not a guardian");'
  says: a guardian confirms by calling the module itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recorded
  source: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  file: candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol
  line: 135
  has: confirmedHashes[recoveryHash][msg.sender] = true;
  says: the direct call records the same confirmation for the caller
  for:
  - evidence-2
  - what
- id: module-enabled
  call: '0x838dde2ed46d6ab6f61e341c74b341008f6a7e6d'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  is: true
  says: the wallet has this module enabled
  for:
  - evidence-3
- id: guardian-of
  call: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  fn: isGuardian(address,address)(bool)
  args:
  - '0x838dde2ed46d6ab6f61e341c74b341008f6a7e6d'
  - '0xed9b4dd21623cec9e07cdf538652dbccbafa57b5'
  is: true
  says: the wallet's guardian is stored in this module
  for:
  - evidence-3
- id: guardians
  call: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  fn: getGuardians(address)(address[])
  args:
  - '0x838dde2ed46d6ab6f61e341c74b341008f6a7e6d'
  is:
  - '0xed9b4dd21623cec9e07cdf538652dbccbafa57b5'
  says: the wallet has one guardian
  for:
  - evidence-3
- id: threshold
  call: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  fn: threshold(address)(uint256)
  args:
  - '0x838dde2ed46d6ab6f61e341c74b341008f6a7e6d'
  is: 1
  says: one guardian confirmation starts a recovery for that wallet
  for:
  - evidence-3
- id: guardian-eoa
  code: '0xed9b4dd21623cec9e07cdf538652dbccbafa57b5'
  is: empty
  says: the guardian is an account with no code at the block
  for:
  - evidence-3
- id: rotate-revoke
  source: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  file: candide-contracts/contracts/modules/social_recovery/storage/GuardianStorage.sol
  line: 69
  has: function revokeGuardianWithThreshold(
  says: a wallet revokes a guardian through this module
  for:
  - notes
- id: rotate-add
  source: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  file: candide-contracts/contracts/modules/social_recovery/storage/GuardianStorage.sol
  line: 44
  has: function addGuardianWithThreshold(
  says: a wallet adds a guardian through this module
  for:
  - notes
- id: modgate
  source: '0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897'
  file: candide-contracts/contracts/modules/social_recovery/storage/GuardianStorage.sol
  line: 36
  has: ISafe(payable(msg.sender)).isModuleEnabled(address(this))
  says: only a Safe that has this module enabled can change its guardians
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4aa5bf7d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating to signed-shortcut-lost, PQ-19, INFORMATIONAL: the guardian
    is not refused, it loses only the relayed signature. This module validates a guardian''s confirmation through
    OpenZeppelin 4.9.0''s SignatureChecker (SignatureChecker.sol 25-28 and 46-48: ECDSA first, then ERC-1271 whenever
    ECDSA does not match), so a guardian whose account takes real code is still asked through ERC-1271, and a guardian
    that is refused there writes the same confirmation slot by calling confirmRecovery itself (lines 135 and 179,
    both counted at 336), with no gate the signature path lacks. Nothing is locked and the module holds /bin/bash;
    the served wallet is Safe 0x838dde... (1.4.1, 3 owners, threshold 2) with this module enabled and one guardian
    0xED9B... (no code) at threshold 1, added by the one call in 90 days. The refuter tested the direct call and
    the fallback itself and agreed with no objection. This address is one of six that run the code; the card judges
    this address alone.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OpenZeppelin 4.9.0 SignatureChecker tries ECDSA then asks the signer through ERC-1271 (lines 25-28, 43), and confirmRecovery (129-135) records the same confirmation for a guardian that calls itself."
  claims: "5e4fda2af00403398940ded68d629966a7a2f20b3b7902f58d6059347516b292"
related: []
---

## What happens

This social recovery module lets a wallet's guardians confirm a new owner set, by a relayed signature or by their own call. A guardian whose account takes real code is asked through ERC-1271; if its new code does not answer, its relayed signature is refused but its own call confirms.

## Evidence

- [validateGuardianSignature](https://etherscan.io/address/0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897#code) checks a guardian's signature with OpenZeppelin 4.9: ecrecover first, then ERC-1271.
- [confirmRecovery](https://etherscan.io/address/0x4aa5bf7d840ac607cb5bd3249e6af6fc86c04897#code) records the same confirmation when the guardian calls the module itself, with no signature.
- The [wallet](https://etherscan.io/address/0x838DdE2eD46d6AB6f61E341C74b341008F6a7e6D) has this module enabled and keeps one guardian here, an account with no code today.

## Reviewer notes

### Mechanism

SocialRecoveryModule keeps a guardian list per wallet (GuardianStorage entries). validateGuardianSignature (SocialRecoveryModule lines 114-117) requires the signer to be a guardian (line 115) and checks its signature with OpenZeppelin 4.9.0's SignatureChecker.isValidSignatureNow (line 116). That library tries ECDSA.tryRecover first (SignatureChecker line 25); under the change an account with real code yields no recovered address (ECDSA lines 139-141), so the second operand runs and the signer's own ERC-1271 is asked (lines 26-28, staticcall line 43). multiConfirmRecovery (lines 170-181) uses it for signatures anyone relays; confirmRecovery (lines 128-135) records the same confirmedHashes entry for a guardian that calls the module itself. So a guardian with real code still counts when its new code answers ERC-1271, and keeps the direct confirmation either way. A wallet revokes and adds guardians through the module (GuardianStorage lines 44, 69) only while the module is enabled on it (line 36).

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 answer that keeps the relayed signature: OpenZeppelin 4.9 asks the signer's ERC-1271 after ecrecover fails (SignatureChecker lines 25-28, 43), so a guardian whose new code answers keeps signing; the card says so and speaks only of the case where it does not.
- Ruled out: a locked wallet: the guardian records the same confirmation by calling confirmRecovery itself (SocialRecoveryModule lines 129, 135), and a wallet can revoke and add guardians through the module (GuardianStorage lines 44, 69, gated at line 36); nothing is locked.
- Ruled out: the address not in use: a Safe has this module enabled and its guardian stored here (checks module-enabled, guardian-of, guardians, threshold), so this is not implementation code used by nobody.
- Ruled out: a replay or a real recovery in the window: the dossier holds no replay of this family (scan.families.fbdd8ec4 replays empty) and the one traced transaction shows no recovery by this address (use.latest_transactions_traced), so nothing here rests on one.
- Ruled out: other code than what runs: the runtime code holds the ERC-1271 selector (check sel1271), as the verified library source has it.
- Ruled out: the other five addresses of this code family: this card is this address's own state and use; the copies are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
