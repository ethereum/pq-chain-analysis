---
id: usdw-7d884930-signed-shortcut-lost
format: 2
title: USDW holders with real code lose v, r, s and r, vs signed paths
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the v, r, s and r, vs signed ways, and only by moving its account to real code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d884930ed7b880aa8ef08236b6561455fa9743c'
  name: USDW
  code: verified
  code_url: https://etherscan.io/address/0x8830dce6cee5334cb4061257023bdafa9d191392#code
  proxy_of: '0x8830dce6cee5334cb4061257023bdafa9d191392'
  copies: 2
  family: 5f47382b56981ba283c87182eddfec24
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell holders that v, r, s permits and v, r, s or r, vs authorizations stop once their account takes real
  code; bytes ones ask ERC-1271.
evidence_level: source
checks:
- id: impl
  storage: '0x7d884930ed7b880aa8ef08236b6561455fa9743c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008830dce6cee5334cb4061257023bdafa9d191392'
  says: the proxy runs USDW 0x8830dce6...1392
  for:
  - what
- id: name
  call: '0x7d884930ed7b880aa8ef08236b6561455fa9743c'
  fn: name()(string)
  is: USDW
  says: the proxy is initialized and its token is named USDW
  for:
  - what
- id: supply
  call: '0x7d884930ed7b880aa8ef08236b6561455fa9743c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no USDW is outstanding at the block
  for:
  - what
- id: paused
  call: '0x7d884930ed7b880aa8ef08236b6561455fa9743c'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: permit-vrs
  source: '0x8830dce6cee5334cb4061257023bdafa9d191392'
  file: lib/m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 81
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), v_, r_, s_);
  says: permit with v, r, s checks the owner named in the call with the v, r, s check
  for:
  - what
  - whose
- id: permit-bytes
  source: '0x8830dce6cee5334cb4061257023bdafa9d191392'
  file: lib/m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 92
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), signature_);
  says: permit with a bytes signature uses the bytes check
  for:
  - notes
- id: approve-direct
  source: '0x8830dce6cee5334cb4061257023bdafa9d191392'
  file: lib/m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 67
  has: _approve(msg.sender, spender_, amount_);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-3
  - justification
  - what
- id: transfer-direct
  source: '0x8830dce6cee5334cb4061257023bdafa9d191392'
  file: lib/m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 97
  has: _transfer(msg.sender, recipient_, amount_);
  says: transfer moves the caller's own tokens with no signature
  for:
  - evidence-3
  - justification
  - what
- id: twa-vrs
  source: '0x8830dce6cee5334cb4061257023bdafa9d191392'
  file: lib/m-extensions/lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 118
  - 124
  has: v_,
  says: transferWithAuthorization with v, r, s uses the v, r, s check
  for:
  - what
- id: twa-vs
  source: '0x8830dce6cee5334cb4061257023bdafa9d191392'
  file: lib/m-extensions/lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 96
  - 101
  has: vs_
  says: transferWithAuthorization with r, vs uses the r, vs check
  for:
  - notes
- id: twa-act
  source: '0x8830dce6cee5334cb4061257023bdafa9d191392'
  file: lib/m-extensions/lib/common/src/ERC3009Upgradeable.sol
  line: 245
  has: _transfer(from_, to_, value_);
  says: a valid authorization moves the named payer's own tokens
  for:
  - what
  - whose
- id: chk-bytes
  source: '0x8830dce6cee5334cb4061257023bdafa9d191392'
  file: lib/m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  lines:
  - 138
  - 146
  has: if (SignatureChecker.isValidERC1271Signature(signer_, digest_, signature_)) return;
  says: the bytes check tries ECDSA, then asks the signer through ERC-1271 with the whole signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: chk-vs
  source: '0x8830dce6cee5334cb4061257023bdafa9d191392'
  file: lib/m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  line: 177
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, r_, vs_));
  says: the r, vs check is ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: chk-vrs
  source: '0x8830dce6cee5334cb4061257023bdafa9d191392'
  file: lib/m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  line: 195
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, v_, r_, s_));
  says: the v, r, s check is ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8830dce6cee5334cb4061257023bdafa9d191392'
  file: lib/m-extensions/lib/common/src/libs/SignatureChecker.sol
  line: 190
  has: signer = ecrecover(digest, v, r, s);
  says: ECDSA uses plain ecrecover, with no fixed gas amount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7d884930, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: the proxy runs the USDW implementation and is initialized and unpaused with zero supply; the v, r, s and r, vs permit and authorization forms use ECDSA-only checks with plain ecrecover; the bytes forms try ECDSA then ERC-1271; approve and transfer act for the caller; authorizations move the named payer's tokens."
  claims: "264ce97beb9447d160ce1ea64d3958a5324ea5bf83df23b176da0b3c0115c5eb"
related: []
---

## What happens

USDW lets a holder approve by permit or move tokens by a signed authorization, besides calling approve or transfer itself. The v, r, s and r, vs forms check ECDSA only, so they stop for a holder whose account takes real code; bytes forms ask ERC-1271. No USDW is outstanding at this date.

## Evidence

- [The v, r, s and r, vs checks](https://etherscan.io/address/0x8830dce6cee5334cb4061257023bdafa9d191392#code) call only the ECDSA validator.
- [The bytes-signature check](https://etherscan.io/address/0x8830dce6cee5334cb4061257023bdafa9d191392#code) tries ECDSA, then asks the signer through ERC-1271.
- [approve and transfer](https://etherscan.io/address/0x8830dce6cee5334cb4061257023bdafa9d191392#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs USDW (JMIExtension on M0's common ERC20Extended and ERC3009). permit and transfer/receiveWithAuthorization and cancelAuthorization each come in a v, r, s form, an r, vs form (ERC3009) and a bytes form. The v, r, s and r, vs forms call _revertIfInvalidSignature overloads that only run SignatureChecker.validateECDSASignature (ERC712ExtendedUpgradeable lines 176-196), which compares ecrecover's result with the owner or payer named in the call. Under EIP-8151 ecrecover returns nothing for an account with real code, so those forms revert for it. The bytes form (lines 138-146) tries ECDSA, then staticcalls isValidSignature(digest, signature) on the signer and accepts the ERC-1271 magic value, so a holder whose new code answers ERC-1271 keeps that form. approve and transfer act for msg.sender with no signature. ecrecover is a plain call with no fixed gas amount. totalSupply is 0 at the block and the token is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: SignatureChecker uses plain ecrecover (line 190), so nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and the contract checks later: a permit or authorization is used in the same transaction that presents it, and the holder can cancel an unused authorization or move its tokens directly.
- Ruled out: an unused implementation: this is the initialized proxy (name() returns USDW) and the dossier records 11 calls in 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
