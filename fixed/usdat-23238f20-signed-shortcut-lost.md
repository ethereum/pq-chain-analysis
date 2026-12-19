---
id: usdat-23238f20-signed-shortcut-lost
format: 2
title: USDat holders whose accounts take real code lose the v,r,s permit
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move to real code lose the ECDSA-only signed forms; approve and transfer still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23238f20b894f29041f48d88ee91131c395aaa71'
  name: USDat
  label: 'Saturn: USDat Token'
  code: verified
  code_url: https://etherscan.io/address/0x496a4a33b6181f4536203488d9a05ac1429e702c#code
  proxy_of: '0x496a4a33b6181f4536203488d9a05ac1429e702c'
  copies: 2
  family: da20bc2e2574e82caea0b47fea7cbcc0
  upgradeable: 'yes'
  admin: '0xcf1072da5f0d127aef99136489bad08bfa3d1a7d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 24875
impact: liveness
action: Tell holders moving to real code to use the bytes-signature forms with ERC-1271, or approve and transfer
  directly.
evidence_level: source
checks:
- id: permit-vrs
  source: '0x496a4a33b6181f4536203488d9a05ac1429e702c'
  file: lib/PYUSDX/lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  lines:
  - 72
  - 82
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), v_, r_, s_);
  says: permit with v, r, s checks the owner's signature through the v,r,s helper
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0x496a4a33b6181f4536203488d9a05ac1429e702c'
  file: lib/PYUSDX/lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 186
  has: _approve(owner_, spender_, amount_);
  says: permit approves the named owner's tokens to the spender
  for:
  - what
  - whose
- id: recover
  source: '0x496a4a33b6181f4536203488d9a05ac1429e702c'
  file: lib/PYUSDX/lib/evm-m-extensions/lib/common/src/libs/SignatureChecker.sol
  line: 190
  has: signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - what
- id: match
  source: '0x496a4a33b6181f4536203488d9a05ac1429e702c'
  file: lib/PYUSDX/lib/evm-m-extensions/lib/common/src/libs/SignatureChecker.sol
  line: 259
  has: 'return (signer == recoveredSigner) ? Error.NoError : Error.SignerMismatch;'
  says: the recovered address must equal the named signer
  for:
  - what
- id: vrs-ecdsa
  source: '0x496a4a33b6181f4536203488d9a05ac1429e702c'
  file: lib/PYUSDX/lib/evm-m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  lines:
  - 188
  - 196
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, v_, r_, s_));
  says: the v,r,s helper reverts unless ECDSA validates, with no ERC-1271 fallback
  for:
  - evidence-1
  - justification
  - what
- id: rvs-ecdsa
  source: '0x496a4a33b6181f4536203488d9a05ac1429e702c'
  file: lib/PYUSDX/lib/evm-m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  lines:
  - 176
  - 178
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, r_, vs_));
  says: the short r,vs helper is ECDSA only
  for:
  - what
- id: bytes-1271
  source: '0x496a4a33b6181f4536203488d9a05ac1429e702c'
  file: lib/PYUSDX/lib/evm-m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  lines:
  - 138
  - 146
  has: if (SignatureChecker.isValidERC1271Signature(signer_, digest_, signature_)) return;
  says: the bytes-signature helper asks ERC-1271 when ECDSA fails
  for:
  - action
  - evidence-1
  - what
- id: approve-direct
  source: '0x496a4a33b6181f4536203488d9a05ac1429e702c'
  file: lib/PYUSDX/lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  lines:
  - 66
  - 69
  has: _approve(msg.sender, spender_, amount_);
  says: approve is a direct call of the holder
  for:
  - action
  - justification
  - what
- id: transfer-direct
  source: '0x496a4a33b6181f4536203488d9a05ac1429e702c'
  file: lib/PYUSDX/lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  lines:
  - 96
  - 99
  has: _transfer(msg.sender, recipient_, amount_);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - justification
  - what
  - whose
- id: sel-permit
  selector: '0x496a4a33b6181f4536203488d9a05ac1429e702c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the permit with v, r, s is in the code that runs
  for:
  - notes
- id: paused
  call: '0x23238f20b894f29041f48d88ee91131c395aaa71'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: tx-permit
  tx: '0x17f78acc97af777aefd4ab06bbeaeda848e4da1b1c7f8929a7f5a4b6f95d7299'
  to: '0xd166337499e176bbc38a1fbd113ab144e5bd2df7'
  ok: true
  says: a holder's depositWithPermit through a vault succeeded
  for:
  - evidence-2
- id: tx-approval
  logs: '0x23238f20b894f29041f48d88ee91131c395aaa71'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 26390344
  to: 26390344
  has: 8346ac89e4b3297f014050dfe8baf87bf7567e63
  says: USDat emitted an Approval for that holder in the block of the deposit
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-23238f20, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. USDat''s v,r,s and r,vs forms of permit and transferWithAuthorization
    check ECDSA only, while its bytes-signature forms fall back to ERC-1271 and direct approve and transfer need
    no signature; the replay passes under EIP-8151 alone and with a delegation, and reverts only with code at the
    signer. The holder can cancel an authorization alone, so it stays a notice: the old LOW becomes INFORMATIONAL.
    The author corrected the old note, which missed the ERC-1271 fallback of the bytes forms, and left project empty.
    The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: all claims settled: v,r,s and r,vs helpers are ECDSA-only with no ERC-1271 fallback (ERC712ExtendedUpgradeable.sol:176-196) beside direct approve/transfer; checks ok, no duplicates"
  claims: "83af76a34af34345497a19378427847e8b784e9bd7b89b64ea35d4629970bd4d"
related: []
---

## What happens

USDat lets a holder approve or move tokens by a signature, checked with ECDSA against the named holder. Its v,r,s and short forms are ECDSA only, so a holder whose account takes real code loses them; bytes forms ask ERC-1271. EIP-7702 delegations keep working. Direct approve and transfer stay open.

## Evidence

- [permit](https://etherscan.io/address/0x496a4a33b6181f4536203488d9a05ac1429e702c#code) with v, r, s checks the signature with ECDSA only; the bytes form asks ERC-1271 when ECDSA fails.
- [A holder's deposit](https://etherscan.io/tx/0x17f78acc97af777aefd4ab06bbeaeda848e4da1b1c7f8929a7f5a4b6f95d7299) through a vault used a USDat permit that the holder signed.

## Reviewer notes

### Mechanism

The proxy runs USDat (implementation 0x496a…). permit(owner,spender,value,deadline,v,r,s) calls _permitAndGetDigest, which approves the owner's tokens, then _revertIfInvalidSignature(v,r,s): SignatureChecker.validateECDSASignature recovers with ecrecover and requires the recovered address to equal the owner, with no ERC-1271 fallback. The (r,vs) overload is the same. The bytes overload tries ECDSA first and, when it fails, asks the owner's account through ERC-1271 isValidSignature. transferWithAuthorization, receiveWithAuthorization and cancelAuthorization (EIP-3009) have the same three forms over the same helpers. Under EIP-8151 ecrecover returns nothing for a holder with real code, so the ECDSA forms revert for that holder; the bytes forms still pass if the new code answers ERC-1271. approve, transfer and transferFrom need no signature. The token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for every form: only the bytes overloads ask ERC-1271 (lines 138-146); the v,r,s and r,vs overloads are ECDSA only (lines 176-196).
- Ruled out: a break with nobody migrating: the family's replay passes under EIP-8151 and with a delegated signer; it fails only with real code at the signer, and its root call is a settlement with other signed steps, so it is not cited.
- Ruled out: a paused token: paused() is false at the block.
- Ruled out: an unused implementation: this address is the proxy users call; its implementation is the code read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
