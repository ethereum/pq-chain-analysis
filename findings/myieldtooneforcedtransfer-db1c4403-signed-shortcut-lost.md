---
id: myieldtooneforcedtransfer-db1c4403-signed-shortcut-lost
format: 2
title: MM Token holders with real code lose v, r, s and r, vs signed paths
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the v, r, s and r, vs signed ways, and only by moving its account to real code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb1c440386b864181c77c02a51b7f4f6dd840df4'
  name: MYieldToOneForcedTransfer
  code: verified
  code_url: https://etherscan.io/address/0x0bd2641004dc0355b7bcccb841c84bb30f607d8e#code
  proxy_of: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcba2409ce8ed4464f658ec7c7d4cd1d8c617b079'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that v, r, s permits and v, r, s or r, vs authorizations stop once their account takes real
  code; bytes ones ask ERC-1271.
evidence_level: source
checks:
- id: impl
  storage: '0xdb1c440386b864181c77c02a51b7f4f6dd840df4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000bd2641004dc0355b7bcccb841c84bb30f607d8e'
  says: the proxy runs MYieldToOneForcedTransfer 0x0bd26410...7d8e
  for:
  - what
- id: adminslot
  storage: '0xdb1c440386b864181c77c02a51b7f4f6dd840df4'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000cba2409ce8ed4464f658ec7c7d4cd1d8c617b079'
  says: the proxy's admin is ProxyAdmin 0xcba2409c...b079
  for:
  - notes
- id: pa-owner
  call: '0xcba2409ce8ed4464f658ec7c7d4cd1d8c617b079'
  fn: owner()(address)
  args: []
  is: '0x7be80b53F6539eAa281E1F29763E4EF8523BB91A'
  says: the ProxyAdmin's owner is 0x7be80b53...b91a
  for:
  - notes
- id: name
  call: '0xdb1c440386b864181c77c02a51b7f4f6dd840df4'
  fn: name()(string)
  args: []
  is: MM Token
  says: the token's name is MM Token
  for:
  - what
- id: symbol
  call: '0xdb1c440386b864181c77c02a51b7f4f6dd840df4'
  fn: symbol()(string)
  args: []
  is: MM
  says: the token's symbol is MM
  for:
  - notes
- id: supply
  call: '0xdb1c440386b864181c77c02a51b7f4f6dd840df4'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no MM tokens are outstanding at the block
  for:
  - what
- id: paused
  call: '0xdb1c440386b864181c77c02a51b7f4f6dd840df4'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: recipient
  call: '0xdb1c440386b864181c77c02a51b7f4f6dd840df4'
  fn: yieldRecipient()(address)
  args: []
  is: '0xCe5f2dBf3173a941d8493fd31a9D40A93ef03381'
  says: the proxy is initialized with a yield recipient
  for:
  - notes
- id: permit-vrs
  source: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  file: lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 81
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), v_, r_, s_);
  says: permit with v, r, s checks the owner named in the call with the v, r, s check
  for:
  - what
  - whose
- id: permit-bytes
  source: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  file: lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 92
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), signature_);
  says: permit with a bytes signature checks the owner named with the bytes check
  for:
  - notes
- id: approve-direct
  source: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  file: lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 67
  has: _approve(msg.sender, spender_, amount_);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-3
  - justification
  - what
- id: transfer-direct
  source: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  file: lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 97
  has: _transfer(msg.sender, recipient_, amount_);
  says: transfer moves the caller's own tokens with no signature
  for:
  - evidence-3
  - justification
  - what
- id: twa-vrs
  source: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  file: lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 118
  - 124
  has: v_,
  says: transferWithAuthorization with v, r, s checks the payer named with the v, r, s check
  for:
  - what
- id: twa-vs
  source: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  file: lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 96
  - 101
  has: vs_
  says: transferWithAuthorization with r, vs checks the payer named with the r, vs check
  for:
  - notes
- id: twa-act
  source: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  file: lib/common/src/ERC3009Upgradeable.sol
  line: 245
  has: _transfer(from_, to_, value_);
  says: a valid authorization moves the named payer's tokens
  for:
  - what
  - whose
- id: chk-bytes
  source: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  file: lib/common/src/ERC712ExtendedUpgradeable.sol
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
  source: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  file: lib/common/src/ERC712ExtendedUpgradeable.sol
  line: 177
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, r_, vs_));
  says: the r, vs check is ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: chk-vrs
  source: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  file: lib/common/src/ERC712ExtendedUpgradeable.sol
  line: 195
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, v_, r_, s_));
  says: the v, r, s check is ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  file: lib/common/src/libs/SignatureChecker.sol
  line: 190
  has: signer = ecrecover(digest, v, r, s);
  says: ECDSA uses plain ecrecover, with no fixed gas amount
  for:
  - evidence-1
- id: match
  source: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  file: lib/common/src/libs/SignatureChecker.sol
  line: 259
  has: 'return (signer == recoveredSigner) ? Error.NoError : Error.SignerMismatch;'
  says: the recovered address must equal the signer named
  for:
  - evidence-1
  - what
- id: erc1271-call
  source: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  file: lib/common/src/libs/SignatureChecker.sol
  lines:
  - 60
  - 62
  has: abi.encodeCall(IERC1271.isValidSignature, (digest, signature))
  says: the ERC-1271 route passes the whole signature to the signer's isValidSignature
  for:
  - action
  - evidence-2
  - what
- id: sel-bytes-permit
  selector: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  fn: permit(address,address,uint256,uint256,bytes)
  says: the deployed code has the bytes-signature permit
  for:
  - evidence-2
- id: sel-vrs-permit
  selector: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the v, r, s permit
  for:
  - notes
- id: bc-1271
  bytecode: '0x0bd2641004dc0355b7bcccb841c84bb30f607d8e'
  has: 1626ba7e
  says: the deployed code holds the ERC-1271 isValidSignature selector it calls
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
- who: r-db1c4403, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MM Token proxy: v,r,s and r,vs permit and authorization signatures stop working for a holder with
    real code, while bytes signatures still go to ERC-1271 and approve and transfer still work. Supply 0, but initialized
    and not paused. INFORMATIONAL PQ-19. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: v,r,s and r,vs overloads call validateECDSASignature only (ERC712ExtendedUpgradeable 176-196); bytes ones fall back to ERC-1271 (138-146); approve/transfer act for msg.sender"
  claims: "ef1dedc04750dded922c60fe21ccb540722e0f600e71ad4a89a36af3122d4850"
related: []
---

## What happens

MM Token has no tokens outstanding at the block; holders approve or pay by direct call or by signature (permit or authorizations). Signatures given as v, r, s or r, vs are ECDSA only and fail for a holder whose account takes real code; bytes ones ask its ERC-1271. EIP-7702 delegations work.

## Evidence

- [The v, r, s and r, vs checks](https://etherscan.io/address/0x0bd2641004dc0355b7bcccb841c84bb30f607d8e#code) compare the ECDSA-recovered address with the holder named and ask nothing else.
- [The bytes check](https://etherscan.io/address/0x0bd2641004dc0355b7bcccb841c84bb30f607d8e#code) falls back to the holder's ERC-1271 with the whole signature.
- [approve and transfer](https://etherscan.io/address/0x0bd2641004dc0355b7bcccb841c84bb30f607d8e#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy whose EIP-1967 implementation slot holds MYieldToOneForcedTransfer 0x0bd26410...7d8e (MYieldToOne over M0's MExtension and the common ERC20Extended, ERC3009 and ERC712Extended). The proxy is initialized as MM Token (MM, 6 decimals), not paused, with a yield recipient set, and its total supply is zero at the block. permit has a v, r, s overload (ERC20ExtendedUpgradeable line 81) and a bytes overload (line 92); transferWithAuthorization, receiveWithAuthorization and cancelAuthorization each have bytes, r+vs and v, r, s overloads (ERC3009Upgradeable lines 67-206). The bytes overloads call _revertIfInvalidSignature(signer, digest, bytes) (ERC712ExtendedUpgradeable 138-146): ECDSA first, then SignatureChecker.isValidERC1271Signature with the whole signature. The r+vs and v, r, s overloads (lines 176-178, 188-196) call SignatureChecker.validateECDSASignature only: plain ecrecover (SignatureChecker line 190), the recovered address compared with the named holder (line 259). Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so only those overloads stop; approve (line 67) and transfer (line 97) act for msg.sender with no signature, and the bytes overloads ask the holder's ERC-1271. The proxy admin is ProxyAdmin 0xcba2409c...b079, owned by 0x7be80b53...b91a.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: every signed path lost: the bytes-signature permit and authorizations ask the holder through ERC-1271 after ECDSA fails (ERC712ExtendedUpgradeable 138-146), so only the v, r, s and r+vs overloads stop.
- Ruled out: a fixed gas amount on the recovery: SignatureChecker calls Solidity's plain ecrecover (line 190) with all gas.
- Ruled out: a signature checked again later: each signed function acts in the same call; nobody relies on the signature afterwards. cancelAuthorization's v, r, s and r+vs overloads also stop, but an authorization signed before the holder takes real code stops recovering anyway.
- Ruled out: an unused address: the proxy is initialized with its own name, symbol and yield recipient and is not paused; its supply is zero at the block, which the card states. The implementation 0x0bd26410...7d8e is only code behind this proxy.
- Ruled out: a team name: the only name in the source is the library author M^0 Labs, which is not shown to be the token's operator, so no project is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
