---
id: usdsctoken-3f99231d-signed-shortcut-lost
format: 2
title: USDSC holders whose accounts take real code lose the standard permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve, transfer and the ERC-1271 signature
  forms still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f99231dd03a9f0e7e3421c92b7b90fbe012985a'
  name: UsdscToken
  project: startale
  code: verified
  code_url: https://etherscan.io/address/0x090de327f3ea32c7215afdc7cdd77d864d7c3db2#code
  proxy_of: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf626479c7b1d8a66149a183b4fa15710edb717b8'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve, transfer or the byte-signature permit and authorizations once their accounts
  take real code.
evidence_level: source
checks:
- id: permitvrs
  source: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  file: lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 81
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), v_, r_, s_);
  says: permit with v, r, s checks the owner's signature through the v, r, s check
  for:
  - evidence-1
  - what
- id: permitbytes
  source: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  file: lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 92
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), signature_);
  says: permit with a byte signature uses the bytes check
  for:
  - action
  - evidence-1
  - what
- id: vrs
  source: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  file: lib/evm-m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  lines:
  - 188
  - 196
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, v_, r_, s_));
  says: the v, r, s check is ECDSA only, with no ERC-1271 call
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: vs
  source: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  file: lib/evm-m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  lines:
  - 176
  - 178
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, r_, vs_));
  says: the compact r, vs check is ECDSA only, with no ERC-1271 call
  for:
  - evidence-2
  - justification
  - what
- id: bytes1271
  source: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  file: lib/evm-m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  lines:
  - 138
  - 146
  has: if (SignatureChecker.isValidERC1271Signature(signer_, digest_, signature_)) return;
  says: the bytes check falls back to asking the signer by ERC-1271 when ECDSA fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  file: lib/evm-m-extensions/lib/common/src/libs/SignatureChecker.sol
  line: 190
  has: signer = ecrecover(digest, v, r, s);
  says: the ECDSA check recovers the signer with ecrecover
  for:
  - what
- id: match
  source: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  file: lib/evm-m-extensions/lib/common/src/libs/SignatureChecker.sol
  line: 259
  has: 'return (signer == recoveredSigner) ? Error.NoError : Error.SignerMismatch;'
  says: the recovered address must equal the named holder
  for:
  - what
- id: twavs
  source: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  file: lib/evm-m-extensions/lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 86
  - 104
  has: bytes32 vs_
  says: transferWithAuthorization has a compact r, vs form that uses the r, vs check
  for:
  - evidence-2
  - what
- id: twavrs
  source: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  file: lib/evm-m-extensions/lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 107
  - 128
  has: uint8 v_,
  says: transferWithAuthorization has a v, r, s form
  for:
  - evidence-2
- id: cancelvrs
  source: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  file: lib/evm-m-extensions/lib/common/src/ERC3009Upgradeable.sol
  line: 206
  has: _revertIfInvalidSignature(authorizer_, _getCancelAuthorizationDigest(authorizer_, nonce_), v_, r_, s_);
  says: cancelAuthorization with v, r, s uses the ECDSA-only check
  for:
  - evidence-2
- id: approve
  source: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  file: lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 67
  has: _approve(msg.sender, spender_, amount_);
  says: a holder can approve by a direct call, without a signature
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  file: lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 97
  has: _transfer(msg.sender, recipient_, amount_);
  says: a holder moves its own balance by a direct call
  for:
  - action
  - justification
  - what
  - whose
- id: freeze
  source: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  file: lib/evm-m-extensions/src/projects/yieldToOne/MYieldToOne.sol
  lines:
  - 196
  - 203
  has: _revertIfFrozen($, sender);
  says: transfers are guarded per account by the freeze list, not by a global pause
  for:
  - notes
- id: notfrozen
  call: '0x3f99231dd03a9f0e7e3421c92b7b90fbe012985a'
  fn: isFrozen(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: 'false'
  says: the freeze list is per account; a sample account is not frozen
  for:
  - notes
- id: impl
  storage: '0x3f99231dd03a9f0e7e3421c92b7b90fbe012985a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  says: the proxy runs the UsdscToken implementation
  for:
  - notes
- id: selpermit
  selector: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the standard permit selector
  for:
  - notes
- id: supply
  call: '0x3f99231dd03a9f0e7e3421c92b7b90fbe012985a'
  fn: totalSupply()(uint256)
  is: '230054428582'
  says: 230,054.428582 USDSC are held by its holders at the block
  for:
  - whose
- id: decimals
  call: '0x3f99231dd03a9f0e7e3421c92b7b90fbe012985a'
  fn: decimals()(uint8)
  is: '6'
  says: the token has 6 decimals
  for:
  - notes
- id: team
  source: '0x090de327f3ea32c7215afdc7cdd77d864d7c3db2'
  file: src/UsdscToken.sol
  line: 20
  has: '@author M0 labs, Startale'
  says: the verified source names Startale as an author of the token
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57-3f99231d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Startale USD (USDSC) proxy running UsdscToken 0x090de327: the v,r,s and compact permit and authorization
    forms check ECDSA only; the byte-signature forms fall back to ERC-1271; approve and transfer direct. Live: only
    a per-account freeze list, no global pause; supply 230,054 USDSC, earning on. Re-rated LOW to INFORMATIONAL,
    PQ-19; project startale from the source author line (M0 Labs co-author). Refuter agrees.'
- who: "reader-57"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: v,r,s and compact permit/authorization forms ECDSA only; byte forms use 1271; only per-account freeze, no global pause (live)"
  claims: "e8a0fa456d0d92f02c7529f23344a0f612dc9566d78da134f520a73d65a98667"
related: []
---

## What happens

USDSC lets holders approve by permit and move tokens by signed authorization, checked with ECDSA. Once a holder's account takes real code, the v, r, s and compact forms fail; an EIP-7702 delegation keeps working. Byte-signature forms ask the account by ERC-1271; approve and transfer stay open.

## Evidence

- [permit](https://etherscan.io/address/0x090de327f3ea32c7215afdc7cdd77d864d7c3db2#code) with v, r, s checks the signature with ECDSA only; the byte-signature form falls back to ERC-1271.
- [transferWithAuthorization](https://etherscan.io/address/0x090de327f3ea32c7215afdc7cdd77d864d7c3db2#code) and its cancel and receive forms use the same ECDSA-only check for their v, r, s and compact forms.

## Reviewer notes

### Mechanism

The proxy delegates to UsdscToken (EIP-1967 slot). permit(owner,spender,value,deadline,v,r,s) (ERC20ExtendedUpgradeable line 81) and the r,vs and v,r,s forms of transferWithAuthorization, receiveWithAuthorization and cancelAuthorization (ERC3009Upgradeable) call _revertIfInvalidSignature (ERC712ExtendedUpgradeable lines 176-178 and 188-196), which runs SignatureChecker.validateECDSASignature: ecrecover (line 190) must equal the named owner or authorizer (line 259), with no ERC-1271 fallback. Under EIP-8151 ecrecover returns nothing for an account with real code, so these forms revert for such holders. The bytes-signature overloads (permit line 92, ERC3009 bytes forms) use lines 138-146: ECDSA first, then an ERC-1271 staticcall to the signer, so an account whose new code answers isValidSignature keeps them. approve (line 67) and transfer (line 97) need no signature. Guards on the path at the block: deadline or validity window and nonce per signature, and the per-account freeze check (MYieldToOne lines 196-203); the token has no global pause, so the signed path is live. Supply at the block: 230,054.428582 USDSC (6 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for the standard forms: the v,r,s and r,vs checks (lines 176-178, 188-196) never call the signer; only the bytes overloads do (lines 138-146), so the standard permit selector 0xd505accf is lost for holders with real code.
- Ruled out: a global pause or closed path: no pause in the sources; the freeze check is per account, and isFrozen(0x...01) is false at the block.
- Ruled out: a rated issue: no fixed gas to the precompile (Solidity ecrecover forwards all gas), and each signature is used in the same call that checks it, so nothing breaks with nobody migrating.
- Ruled out: unused implementation: the address is the proxy whose EIP-1967 slot points at 0x090de327 and whose supply is 230,054.428582 USDSC.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
