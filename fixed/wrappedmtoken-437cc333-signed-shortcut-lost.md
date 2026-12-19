---
id: wrappedmtoken-437cc333-signed-shortcut-lost
format: 2
title: Wrapped M holders whose accounts take real code lose ECDSA-only signed paths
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
  address: '0x437cc33344a0b27a429f795ff6b469c72698b291'
  name: WrappedMToken
  project: m0
  code: verified
  code_url: https://etherscan.io/address/0x6d9db63afccf515f393d5e65be69d38bb3b29d13#code
  proxy_of: '0x6d9db63afccf515f393d5e65be69d38bb3b29d13'
  copies: 2
  family: 544acfe177a2cc7468f6e1ea1d01778c
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8027
impact: liveness
action: Use approve and transfer directly, or the byte-string signature forms, before moving an account to real
  code.
evidence_level: source
checks:
- id: impl
  storage: '0x437cc33344a0b27a429f795ff6b469c72698b291'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006d9db63afccf515f393d5e65be69d38bb3b29d13'
  says: the proxy runs the WrappedMToken implementation at the block
  for:
  - notes
- id: permit-vrs
  source: '0x6d9db63afccf515f393d5e65be69d38bb3b29d13'
  file: lib/common/src/ERC20Extended.sol
  line: 67
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), v_, r_, s_);
  says: permit with v, r, s approves the spender when the owner's signature checks
  for:
  - evidence-1
  - what
- id: ecdsa-only-vrs
  source: '0x6d9db63afccf515f393d5e65be69d38bb3b29d13'
  file: lib/common/src/ERC712Extended.sol
  line: 189
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, v_, r_, s_));
  says: the v, r, s signature check runs ECDSA only
  for:
  - evidence-1
  - evidence-2
  - what
- id: ecdsa-only-vs
  source: '0x6d9db63afccf515f393d5e65be69d38bb3b29d13'
  file: lib/common/src/ERC712Extended.sol
  line: 171
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, r_, vs_));
  says: the short r, vs signature check runs ECDSA only
  for:
  - what
- id: fallback
  source: '0x6d9db63afccf515f393d5e65be69d38bb3b29d13'
  file: lib/common/src/ERC712Extended.sol
  lines:
  - 132
  - 138
  has: if (SignatureChecker.isValidERC1271Signature(signer_, digest_, signature_)) return;
  says: the byte-string signature check tries ECDSA, then asks the signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x6d9db63afccf515f393d5e65be69d38bb3b29d13'
  file: lib/common/src/libs/SignatureChecker.sol
  line: 190
  has: signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with the ecrecover precompile, called with all gas
  for:
  - justification
- id: zero
  source: '0x6d9db63afccf515f393d5e65be69d38bb3b29d13'
  file: lib/common/src/libs/SignatureChecker.sol
  line: 192
  has: (signer == address(0)) ? (Error.InvalidSignature, address(0))
  says: a recovery that returns nothing is an invalid signature
  for:
  - evidence-2
  - justification
  - what
- id: transfer-auth
  source: '0x6d9db63afccf515f393d5e65be69d38bb3b29d13'
  file: lib/common/src/ERC3009.sol
  lines:
  - 100
  - 110
  has: _transferWithAuthorization(from_, to_, value_, validAfter_, validBefore_, nonce_);
  says: transferWithAuthorization with v, r, s moves the signer's tokens for whoever submits the signature
  for:
  - evidence-2
  - what
- id: approve
  source: '0x6d9db63afccf515f393d5e65be69d38bb3b29d13'
  file: lib/common/src/ERC20Extended.sol
  line: 53
  has: _approve(msg.sender, spender_, amount_);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer
  source: '0x6d9db63afccf515f393d5e65be69d38bb3b29d13'
  file: lib/common/src/ERC20Extended.sol
  line: 83
  has: _transfer(msg.sender, recipient_, amount_);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: not-paused
  call: '0x437cc33344a0b27a429f795ff6b469c72698b291'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0x437cc33344a0b27a429f795ff6b469c72698b291'
  fn: totalSupply()(uint256)
  is: '67748667026860'
  says: holders hold about 67.7 million wM at the block
  for:
  - notes
- id: team
  source: '0x6d9db63afccf515f393d5e65be69d38bb3b29d13'
  file: src/WrappedMToken.sol
  line: 35
  has: '@author M0 Labs'
  says: the verified source names M0 Labs as its author
  for:
  - project
- id: token-name
  call: '0x437cc33344a0b27a429f795ff6b469c72698b291'
  fn: name()(string)
  is: M (Wrapped) by M0
  says: the token names itself M (Wrapped) by M0
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-437cc333, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: M0''s Wrapped M token (verified WrappedMToken behind a proxy): the v,r,s and r,vs forms of permit
    and the transfer, receive and cancel authorisations check ECDSA only; the byte-string forms fall back to ERC-1271,
    and approve and transfer stay open. A PQ-19 migration notice, INFORMATIONAL (was LOW). The refuter agreed; no
    corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: v,r,s and r,vs permit/ERC3009 overloads run ECDSA only (ERC712Extended:171,189); bytes forms fall back to ERC-1271 (132-138); approve/transfer stay direct (ERC20Extended:53,83)"
  claims: "ca1f08003a56aea113571e725a7bce185267c1be7a361dd25e2c6e82a87038da"
related: []
---

## What happens

This token lets holders approve and transfer wrapped M by a signature anyone submits, or by calling approve and transfer themselves. A holder whose account takes real code loses the forms that check only ECDSA; the byte-string forms ask its code by ERC-1271.

## Evidence

- [permit](https://etherscan.io/address/0x6d9db63afccf515f393d5e65be69d38bb3b29d13#code) with v, r, s checks the owner by ECDSA alone; the byte-string permit falls back to ERC-1271.
- [transferWithAuthorization](https://etherscan.io/address/0x6d9db63afccf515f393d5e65be69d38bb3b29d13#code) with v, r, s moves the signer's tokens on an ECDSA check alone, which fails when recovery returns nothing.
- [approve and transfer](https://etherscan.io/address/0x6d9db63afccf515f393d5e65be69d38bb3b29d13#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The proxy delegates every call to WrappedMToken (implementation slot read at the block). permit(owner,spender,value,deadline,v,r,s) (ERC20Extended line 67) and the v,r,s and r,vs overloads of transferWithAuthorization, receiveWithAuthorization and cancelAuthorization (ERC3009) call _revertIfInvalidSignature overloads that only run SignatureChecker.validateECDSASignature (ERC712Extended lines 171, 189), which recovers with ecrecover (SignatureChecker line 190) and compares with the named owner. Under EIP-8151 ecrecover returns zero for an account with real code, so these revert with InvalidSignature (line 192). The overloads taking a bytes signature (permit at ERC20Extended line 78 and the bytes ERC3009 functions) go through ERC712Extended lines 132-138: ECDSA first, then the signer's isValidSignature (ERC-1271), so a migrated holder whose code answers ERC-1271 keeps those. Direct equivalents: approve (line 53) and transfer (line 83), each for msg.sender. Pause and freeze checks in WrappedMToken._transfer and _approve apply to direct and signed paths alike.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: present only for the byte-string overloads (ERC712Extended lines 132-138); the v,r,s and r,vs overloads have none, so the notice stands for those.
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with all gas (SignatureChecker line 190), and the proxy forwards all gas; the dossier lists no replays for this code, so nothing breaks with nobody migrating.
- Ruled out: a closed signed path: paused() is false at the block, and the pause check in _transfer (WrappedMToken line 582) covers direct and signed transfers alike.
- Ruled out: a signature another party holds and acts on later: each signature is checked in the same call that uses it, so this is a notice, not a rated finding.
- Ruled out: an unused address: the token has a total supply of about 67.7 million wM (6 decimals) at the block and the dossier counts 8,027 calls in 90 days; the proxy itself holds nothing, so whose is left empty. The dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
