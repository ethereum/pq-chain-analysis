---
id: powertoken-5983b89f-signed-shortcut-lost
format: 2
title: POWER holders whose accounts take real code lose ECDSA-only signed paths
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; direct calls stay open and an EIP-7702 delegation keeps
  signing.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  name: PowerToken
  project: m0
  code: verified
  code_url: https://etherscan.io/address/0x5983b89fa184f14917013b9c3062afd9434c5b03#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 83
impact: liveness
action: Use approve, transfer and delegate directly, or the byte-string signature forms, before moving an account
  to real code.
evidence_level: source
checks:
- id: permit-vrs
  source: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  file: lib/ttg/lib/common/src/ERC20Extended.sol
  line: 65
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), v_, r_, s_);
  says: permit with v, r, s approves the spender when the owner's signature checks
  for:
  - evidence-1
  - what
- id: ecdsa-only-vrs
  source: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  file: lib/ttg/lib/common/src/ERC712Extended.sol
  line: 181
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, v_, r_, s_));
  says: the v, r, s signature check runs ECDSA only
  for:
  - evidence-1
  - what
- id: ecdsa-only-vs
  source: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  file: lib/ttg/lib/common/src/ERC712Extended.sol
  line: 163
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, r_, vs_));
  says: the short r, vs signature check runs ECDSA only
  for:
  - what
- id: fallback
  source: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  file: lib/ttg/lib/common/src/ERC712Extended.sol
  lines:
  - 124
  - 131
  has: if (SignatureChecker.isValidERC1271Signature(signer_, digest_, signature_)) return;
  says: the byte-string signature check tries ECDSA, then asks the signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  file: lib/ttg/lib/common/src/libs/SignatureChecker.sol
  line: 190
  has: signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with the ecrecover precompile, called with all gas
  for:
  - justification
- id: zero
  source: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  file: lib/ttg/lib/common/src/libs/SignatureChecker.sol
  line: 192
  has: (signer == address(0)) ? (Error.InvalidSignature, address(0))
  says: a recovery that returns nothing is an invalid signature
  for:
  - evidence-2
  - justification
  - what
- id: delegate-sig
  source: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  file: lib/ttg/src/abstract/ERC5805.sol
  lines:
  - 40
  - 44
  has: address signer_ = _getSignerAndRevertIfInvalidSignature(digest_, v_, r_, s_);
  says: delegateBySig with v, r, s delegates the votes of the address ECDSA recovers
  for:
  - evidence-2
  - what
- id: transfer-auth
  source: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  file: lib/ttg/lib/common/src/ERC3009.sol
  lines:
  - 100
  - 110
  has: _transferWithAuthorization(from_, to_, value_, validAfter_, validBefore_, nonce_);
  says: transferWithAuthorization moves the signer's tokens for whoever submits the signature
  for:
  - what
- id: approve
  source: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  file: lib/ttg/lib/common/src/ERC20Extended.sol
  line: 51
  has: _approve(msg.sender, spender_, amount_);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer
  source: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  file: lib/ttg/lib/common/src/ERC20Extended.sol
  line: 81
  has: _transfer(msg.sender, recipient_, amount_);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  source: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  file: lib/ttg/src/abstract/ERC5805.sol
  lines:
  - 26
  - 27
  has: _delegate(msg.sender, delegatee_);
  says: delegate sets the caller's delegatee with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: team
  source: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  file: lib/ttg/src/PowerToken.sol
  line: 35
  has: '@author M^0 Labs'
  says: the verified source names M^0 Labs as its author
  for:
  - project
- id: token-name
  call: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  fn: name()(string)
  is: Power by M^0
  says: the token names itself Power by M^0
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-5983b89f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Power by M^0 (POWER): permit, transferWithAuthorization and delegateBySig in their v,r,s forms
    are ECDSA-only, so a holder whose account takes real code loses them; the byte-string forms fall back to ERC-1271
    and direct approve, transfer and delegate stay open. PQ-19, INFORMATIONAL from LOW. Team m0 from the verified
    source''s @author line, with a check. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: v,r,s permit, ERC3009 and delegateBySig run ECDSA only; byte-string forms use SignatureChecker with ERC-1271; approve/transfer/delegate are direct; @author M^0"
  claims: "0b94ade60be07b86338e21446622e55f7835d9528ffd694df6381d939128470a"
related: []
---

## What happens

This token lets holders approve, transfer and delegate votes by a signature that anyone submits, or by calling approve, transfer and delegate themselves. A holder whose account takes real code loses the forms that check only ECDSA; the byte-string forms ask its code by ERC-1271.

## Evidence

- [permit](https://etherscan.io/address/0x5983b89fa184f14917013b9c3062afd9434c5b03#code) with v, r, s checks the owner by ECDSA alone; the byte-string permit falls back to ERC-1271.
- [delegateBySig](https://etherscan.io/address/0x5983b89fa184f14917013b9c3062afd9434c5b03#code) with v, r, s delegates for whatever address ECDSA recovers, with no other check.
- [approve, transfer and delegate](https://etherscan.io/address/0x5983b89fa184f14917013b9c3062afd9434c5b03#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit(owner,spender,value,deadline,v,r,s) (ERC20Extended line 65) and the v,r,s and r,vs overloads of transferWithAuthorization, receiveWithAuthorization and cancelAuthorization (ERC3009) call _revertIfInvalidSignature overloads that only run SignatureChecker.validateECDSASignature (ERC712Extended lines 163, 181), which recovers with ecrecover (SignatureChecker line 190) and compares with the named owner. Under EIP-8151 ecrecover returns zero for an account with real code, so these revert with InvalidSignature (line 192). delegateBySig(delegatee,nonce,expiry,v,r,s) (ERC5805 line 40) delegates for the recovered address, so a migrated holder cannot use it. The overloads taking a bytes signature (permit, the ERC3009 functions, delegateBySig(account,...,bytes) at EpochBasedVoteToken line 72) go through ERC712Extended lines 124-131: ECDSA first, then the signer's isValidSignature (ERC-1271), so a migrated holder whose code answers ERC-1271 keeps those. Direct equivalents: approve (line 51), transfer (line 81), delegate (ERC5805 line 27), each for msg.sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: present only for the byte-string overloads (ERC712Extended lines 124-131); the v,r,s and r,vs overloads and delegateBySig(v,r,s) have none, so the notice stands for those.
- Ruled out: a pause or switch that closes the signed paths: none in the code; transfers and delegation are refused during voting epochs (notDuringVoteEpoch), which applies equally to the direct and the signed forms.
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with all gas (SignatureChecker line 190), so nothing breaks with nobody migrating.
- Ruled out: copies: the dossier lists none; the family has one address, this one, which answers name() as Power by M^0 at the block.
- Ruled out: whose money: the address holds 0.01 WETH, its cash token, which buy() sends to the vault rather than here; whose it is is not established, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
