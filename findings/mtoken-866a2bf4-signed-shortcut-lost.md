---
id: mtoken-866a2bf4-signed-shortcut-lost
format: 2
title: M holders whose accounts take real code lose ECDSA-only signed paths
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
  address: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  name: MToken
  project: m0
  code: verified
  code_url: https://etherscan.io/address/0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17754
impact: liveness
action: Use approve and transfer directly, or the byte-string signature forms, before moving an account to real
  code.
evidence_level: source
checks:
- id: permit-vrs
  source: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  file: lib/protocol/lib/common/src/ERC20Extended.sol
  line: 65
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), v_, r_, s_);
  says: permit with v, r, s approves the spender when the owner's signature checks
  for:
  - evidence-1
  - what
- id: ecdsa-only-vrs
  source: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  file: lib/protocol/lib/common/src/ERC712Extended.sol
  line: 181
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, v_, r_, s_));
  says: the v, r, s signature check runs ECDSA only
  for:
  - evidence-1
  - evidence-2
  - what
- id: ecdsa-only-vs
  source: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  file: lib/protocol/lib/common/src/ERC712Extended.sol
  line: 163
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, r_, vs_));
  says: the short r, vs signature check runs ECDSA only
  for:
  - what
- id: fallback
  source: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  file: lib/protocol/lib/common/src/ERC712Extended.sol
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
  source: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  file: lib/protocol/lib/common/src/libs/SignatureChecker.sol
  line: 190
  has: signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with the ecrecover precompile, called with all gas
  for:
  - justification
- id: zero
  source: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  file: lib/protocol/lib/common/src/libs/SignatureChecker.sol
  line: 192
  has: (signer == address(0)) ? (Error.InvalidSignature, address(0))
  says: a recovery that returns nothing is an invalid signature
  for:
  - evidence-2
  - justification
  - what
- id: transfer-auth
  source: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  file: lib/protocol/lib/common/src/ERC3009.sol
  lines:
  - 100
  - 110
  has: _transferWithAuthorization(from_, to_, value_, validAfter_, validBefore_, nonce_);
  says: transferWithAuthorization with v, r, s moves the signer's tokens for whoever submits the signature
  for:
  - evidence-2
  - what
- id: approve
  source: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  file: lib/protocol/lib/common/src/ERC20Extended.sol
  line: 51
  has: _approve(msg.sender, spender_, amount_);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer
  source: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  file: lib/protocol/lib/common/src/ERC20Extended.sol
  line: 81
  has: _transfer(msg.sender, recipient_, amount_);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: team
  source: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  file: lib/protocol/src/MToken.sol
  line: 34
  has: '@author M^0 Labs'
  says: the verified source names M^0 Labs as its author
  for:
  - project
- id: token-name
  call: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  fn: name()(string)
  is: M by M^0
  says: the token names itself M by M^0
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-866a2bf4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: M by M^0 (verified): the v,r,s and r,vs forms of permit and transfer/receive/cancelWithAuthorization
    accept only ECDSA; the byte-string forms fall back to ERC-1271, and approve and transfer stay direct. Re-rated
    from LOW to INFORMATIONAL PQ-19. Project m0 from the source''s author line and name(). Refuter agreed; no correction
    by the reader.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: v,r,s and r,vs permit/ERC3009 overloads run ECDSA only (ERC712Extended.sol:163,181; SignatureChecker.sol:190-192); bytes forms add ERC-1271 (124-131); approve/transfer act for msg.sender"
  claims: "d51a15403d4177f0beb79a3f8ca4a02215bc24d84b6f6f8c1f52031dcdeeeb89"
related: []
---

## What happens

This token lets holders approve and transfer M by a signature that anyone submits, or by calling approve and transfer themselves. A holder whose account takes real code loses the forms that check only ECDSA; the byte-string forms ask its code by ERC-1271.

## Evidence

- [permit](https://etherscan.io/address/0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b#code) with v, r, s checks the owner by ECDSA alone; the byte-string permit falls back to ERC-1271.
- [transferWithAuthorization](https://etherscan.io/address/0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b#code) with v, r, s moves the signer's M on an ECDSA check alone, which fails when recovery returns nothing.
- [approve and transfer](https://etherscan.io/address/0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit(owner,spender,value,deadline,v,r,s) (ERC20Extended line 65) and the v,r,s and r,vs overloads of transferWithAuthorization, receiveWithAuthorization and cancelAuthorization (ERC3009) call _revertIfInvalidSignature overloads that only run SignatureChecker.validateECDSASignature (ERC712Extended lines 163, 181), which recovers with ecrecover (SignatureChecker line 190) and compares with the named owner. Under EIP-8151 ecrecover returns zero for an account with real code, so these revert with InvalidSignature (line 192). The overloads taking a bytes signature (permit at ERC20Extended line 76 and the bytes ERC3009 functions) go through ERC712Extended lines 124-131: ECDSA first, then the signer's isValidSignature (ERC-1271), so a migrated holder whose code answers ERC-1271 keeps those. Direct equivalents: approve (line 51) and transfer (line 81), each for msg.sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: present only for the byte-string overloads (ERC712Extended lines 124-131); the v,r,s and r,vs overloads have none, so the notice stands for those.
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with all gas (SignatureChecker line 190), so nothing breaks with nobody migrating; the dossier lists no replays for this code.
- Ruled out: a pause or switch that closes the signed paths: MToken has none; _transfer checks only a non-zero recipient and the balance, for direct and signed transfers alike.
- Ruled out: a signature that another party holds and acts on later: each signature is checked in the same call that uses it, so this is a notice, not a rated finding.
- Ruled out: copies: the dossier lists none; the token answers name() as M by M^0 at the block. The address itself holds nothing, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
