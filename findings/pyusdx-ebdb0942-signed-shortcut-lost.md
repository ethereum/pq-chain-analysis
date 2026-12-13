---
id: pyusdx-ebdb0942-signed-shortcut-lost
format: 2
title: PYUSDx holders whose accounts take real code lose some signed permits
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve and transfer still work by direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xebdb0942ce16386ab90718c7bd10c91cdb66b14d'
  name: PYUSDX
  code: verified
  code_url: https://etherscan.io/address/0x0568d0a74145fd557b3541897bc6878f5c6e9c8c#code
  proxy_of: '0x0568d0a74145fd557b3541897bc6878f5c6e9c8c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb8a874137df3d4b0f19490eb06cfbe6b6d35e581'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to sign with the bytes signature forms, or to approve and transfer directly, once their accounts
  take real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x0568d0a74145fd557b3541897bc6878f5c6e9c8c'
  file: lib/evm-m-extensions/lib/common/src/libs/SignatureChecker.sol
  line: 190
  has: signer = ecrecover(digest, v, r, s);
  says: signatures are recovered with the ecrecover precompile
  for:
  - what
- id: permit-vrs
  source: '0x0568d0a74145fd557b3541897bc6878f5c6e9c8c'
  file: lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 81
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), v_, r_, s_);
  says: permit with v, r, s checks the owner's signature
  for:
  - evidence-1
  - what
- id: ecdsa-only
  source: '0x0568d0a74145fd557b3541897bc6878f5c6e9c8c'
  file: lib/evm-m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  line: 195
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, v_, r_, s_));
  says: the v, r, s check is ECDSA only, with no ERC-1271 fallback
  for:
  - evidence-1
  - justification
  - what
- id: bytes-path
  source: '0x0568d0a74145fd557b3541897bc6878f5c6e9c8c'
  file: lib/evm-m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  lines:
  - 139
  - 143
  has: if (SignatureChecker.isValidERC1271Signature(signer_, digest_, signature_)) return;
  says: the bytes signature check tries ECDSA, then asks the signer through ERC-1271
  for:
  - action
  - evidence-2
  - what
- id: twa-bytes
  source: '0x0568d0a74145fd557b3541897bc6878f5c6e9c8c'
  file: lib/evm-m-extensions/lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 76
  - 82
  has: _transferWithAuthorization(from_, to_, value_, validAfter_, validBefore_, nonce_);
  says: transferWithAuthorization moves tokens once the sender's signature checks
  for:
  - what
- id: approve
  source: '0x0568d0a74145fd557b3541897bc6878f5c6e9c8c'
  file: lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  lines:
  - 66
  - 67
  has: _approve(msg.sender, spender_, amount_);
  says: approve sets an allowance by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0x0568d0a74145fd557b3541897bc6878f5c6e9c8c'
  file: lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  lines:
  - 96
  - 97
  has: _transfer(msg.sender, recipient_, amount_);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - justification
  - what
  - whose
- id: supply
  call: '0xebdb0942ce16386ab90718c7bd10c91cdb66b14d'
  fn: totalSupply()(uint256)
  is: '97493624063232'
  says: holders hold about 97.49 million PYUSDx at the block
  for:
  - whose
- id: unpaused
  call: '0xebdb0942ce16386ab90718c7bd10c91cdb66b14d'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ebdb0942, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PYUSDx proxy running PYUSDX 0x0568d0a7: the v,r,s and short-signature forms of permit and transfer
    authorizations are ECDSA-only (ERC712ExtendedUpgradeable.sol 177, 195); the bytes forms fall back to ERC-1271
    (line 143); approve and transfer work directly. LOW to INFORMATIONAL, PQ-19 migration notice. Project left empty.
    Refuter agrees.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all checks ok: permit(v,r,s) and short forms ECDSA-only (ERC712ExtendedUpgradeable.sol:195), bytes forms fall back to ERC-1271, approve/transfer direct, unpaused at block"
  claims: "f69444e64bdf9d7c910a91f4ee07906144047fbb98eb073a20cef475fff00a5a"
related: []
---

## What happens

PYUSDx takes signed permits and transfers, checked with ECDSA. A holder whose account takes real code loses the v, r, s and short forms; an EIP-7702 delegation keeps working. The bytes forms fall back to ERC-1271, and approve and transfer still work directly.

## Evidence

- [permit](https://etherscan.io/address/0x0568d0a74145fd557b3541897bc6878f5c6e9c8c#code) with v, r, s checks only an ECDSA signature of the owner.
- [The bytes signature check](https://etherscan.io/address/0x0568d0a74145fd557b3541897bc6878f5c6e9c8c#code) tries ECDSA first, then asks the signer through ERC-1271.

## Reviewer notes

### Mechanism

The proxy runs PYUSDX, which inherits ERC20ExtendedUpgradeable and ERC3009Upgradeable. permit(v,r,s) (ERC20ExtendedUpgradeable line 81) and the (r,vs) and (v,r,s) forms of transferWithAuthorization, receiveWithAuthorization and cancelAuthorization call _revertIfInvalidSignature overloads (ERC712ExtendedUpgradeable lines 176-195) that only run SignatureChecker.validateECDSASignature, which calls ecrecover (SignatureChecker line 190) and compares the result with the named owner. Under EIP-8151 ecrecover returns nothing for an account with real code, so these forms revert for it. The bytes forms (permit line 92, transferWithAuthorization line 76) use the overload at lines 138-146, which falls back to isValidERC1271Signature on the signer. approve (line 66) and transfer (line 96) take no signature. At the block the token is not paused and has a supply of about 97.49 million PYUSDx (6 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (ecrecover is called directly) and no signature another party holds is checked later; the signature is used in the same call.
- Ruled out: closed path: paused() is false at the block, so permit and authorizations are live.
- Ruled out: the proxy itself holds nothing ($0 at the block); the money at stake is the holders' tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
