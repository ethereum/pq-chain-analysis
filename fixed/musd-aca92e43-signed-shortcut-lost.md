---
id: musd-aca92e43-signed-shortcut-lost
format: 2
title: mUSD holders whose accounts take real code lose v, r, s and r, vs signed paths
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the v, r, s and r, vs signed ways, and only by moving its account to real code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaca92e438df0b2401ff60da7e4337b687a2435da'
  name: MUSD
  code: verified
  code_url: https://etherscan.io/address/0x37a309611e1d278cddc341e479957ec8bc6256ce#code
  proxy_of: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  copies: 1
  upgradeable: 'yes'
  admin: '0x685e7f8c9414bfa716b254b349153e2317929ac9'
value:
  usd: 1931
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that v, r, s and r, vs permits and authorizations stop once their account takes real code;
  bytes ones ask ERC-1271.
evidence_level: source
checks:
- id: impl
  storage: '0xaca92e438df0b2401ff60da7e4337b687a2435da'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000037a309611e1d278cddc341e479957ec8bc6256ce'
  says: the proxy runs MUSD 0x37a30961...56ce
  for:
  - what
- id: adminslot
  storage: '0xaca92e438df0b2401ff60da7e4337b687a2435da'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000685e7f8c9414bfa716b254b349153e2317929ac9'
  says: the proxy's admin is ProxyAdmin 0x685e7f8c...9ac9
  for:
  - notes
- id: pa-owner
  call: '0x685e7f8c9414bfa716b254b349153e2317929ac9'
  fn: owner()(address)
  is: '0x7701f4fa4592f59a6cd0e3ac1c182b3c3173c280'
  says: the ProxyAdmin's owner is 0x7701f4fa...c280
  for:
  - notes
- id: name
  call: '0xaca92e438df0b2401ff60da7e4337b687a2435da'
  fn: name()(string)
  is: MetaMask USD
  says: the token's name is MetaMask USD
  for:
  - what
- id: symbol
  call: '0xaca92e438df0b2401ff60da7e4337b687a2435da'
  fn: symbol()(string)
  is: mUSD
  says: the token's symbol is mUSD
  for:
  - notes
- id: supply
  call: '0xaca92e438df0b2401ff60da7e4337b687a2435da'
  fn: totalSupply()(uint256)
  is: '10647070901784'
  says: '10,647,070.90 mUSD (6 decimals) are outstanding, held by others: the token is in use'
  for:
  - what
  - whose
- id: paused
  call: '0xaca92e438df0b2401ff60da7e4337b687a2435da'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: permit-vrs
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), v_, r_, s_);
  says: permit with v, r, s checks the owner named in the call with the v, r, s check
  line: 81
  for:
  - what
  - whose
- id: permit-bytes
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), signature_);
  says: permit with a bytes signature checks the owner named with the bytes check
  line: 92
  for:
  - notes
- id: approve-direct
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  has: _approve(msg.sender, spender_, amount_);
  says: approve sets the caller's own allowance with no signature
  line: 67
  for:
  - evidence-3
  - justification
  - what
- id: transfer-direct
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  has: _transfer(msg.sender, recipient_, amount_);
  says: transfer moves the caller's own tokens with no signature
  line: 97
  for:
  - evidence-3
  - justification
  - what
- id: twa-vrs
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/ERC3009Upgradeable.sol
  has: v_,
  says: transferWithAuthorization with v, r, s checks the payer named with the v, r, s check
  lines:
  - 118
  - 124
  for:
  - what
- id: twa-vs
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/ERC3009Upgradeable.sol
  has: vs_
  says: transferWithAuthorization with r, vs checks the payer named with the r, vs check
  lines:
  - 97
  - 101
  for:
  - notes
- id: twa-bytes
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/ERC3009Upgradeable.sol
  has: signature_
  says: transferWithAuthorization with bytes checks the payer named with the bytes check
  lines:
  - 76
  - 80
  for:
  - notes
- id: rwa-vrs
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/ERC3009Upgradeable.sol
  has: v_,
  says: receiveWithAuthorization with v, r, s uses the v, r, s check
  lines:
  - 181
  - 187
  for:
  - notes
- id: twa-act
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/ERC3009Upgradeable.sol
  has: _transfer(from_, to_, value_);
  says: a valid authorization moves the named payer's tokens
  line: 245
  for:
  - what
  - whose
- id: chk-bytes
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  has: if (SignatureChecker.isValidERC1271Signature(signer_, digest_, signature_)) return;
  says: the bytes check tries ECDSA, then asks the signer through ERC-1271 with the whole signature
  lines:
  - 138
  - 146
  for:
  - action
  - evidence-2
  - justification
  - what
- id: chk-vs
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, r_, vs_));
  says: the r, vs check is ECDSA only
  line: 177
  for:
  - action
  - evidence-1
  - justification
  - what
- id: chk-vrs
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, v_, r_, s_));
  says: the v, r, s check is ECDSA only
  line: 195
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/libs/SignatureChecker.sol
  has: signer = ecrecover(digest, v, r, s);
  says: ECDSA uses plain ecrecover, with no fixed gas amount
  line: 190
  for:
  - evidence-1
- id: match
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/libs/SignatureChecker.sol
  has: 'return (signer == recoveredSigner) ? Error.NoError : Error.SignerMismatch;'
  says: the recovered address must equal the signer named
  line: 259
  for:
  - evidence-1
  - what
- id: erc1271-call
  source: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  file: lib/evm-m-extensions/lib/common/src/libs/SignatureChecker.sol
  has: abi.encodeCall(IERC1271.isValidSignature, (digest, signature))
  says: the ERC-1271 route passes the whole signature to the signer's isValidSignature
  lines:
  - 60
  - 62
  for:
  - action
  - evidence-2
  - what
- id: sel-bytes-permit
  selector: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  fn: permit(address,address,uint256,uint256,bytes)
  says: the deployed code has the bytes-signature permit
  for:
  - evidence-2
- id: sel-vrs-permit
  selector: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the v, r, s permit
  for:
  - notes
- id: bc-1271
  bytecode: '0x37a309611e1d278cddc341e479957ec8bc6256ce'
  has: 1626ba7e
  says: the deployed code holds the ERC-1271 isValidSignature selector it calls
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aca92e43, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 / title / justification / action: the compact r, vs (EIP-2098) overloads of transferWithAuthorization,
    receiveWithAuthorization and cancelAuthorization are ECDSA only too (ERC712ExtendedUpgradeable line 177) and
    are lost the same way, but the card names only v, r, s. Fix: say ''v, r, s and compact r, vs'' in what-2 (''Signatures
    given as v, r, s or r, vs are ECDSA only ...''), the title (''lose v, r, s and r, vs signed paths''), the justification
    and the action (''Tell holders that v, r, s and r (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (MetaMask USD proxy of the removed mUSD implementation 0x37a3...56ce): permit
    and transfer/receive/cancel authorizations in v,r,s and r,vs forms are ECDSA only; bytes forms fall back to
    ERC-1271; approve and transfer stay direct; 10.6M mUSD backed by M held for holders (users). INFORMATIONAL PQ-19,
    liveness. Refuter objected that r,vs forms are lost too; the reader applied its wording and resubmitted ACCEPTED.'
related: []
---

## What happens

MetaMask USD has 10,647,070.90 mUSD outstanding; holders approve or pay by direct call or by signature (permit or authorizations). Signatures given as v, r, s or r, vs are ECDSA only and fail for a holder whose account takes real code; bytes ones ask its ERC-1271. EIP-7702 delegations work.

## Evidence

- [The v, r, s and r, vs checks](https://etherscan.io/address/0x37a309611e1d278cddc341e479957ec8bc6256ce#code) compare the ECDSA-recovered address with the holder named and ask nothing else.
- [The bytes check](https://etherscan.io/address/0x37a309611e1d278cddc341e479957ec8bc6256ce#code) falls back to the holder's ERC-1271 with the whole signature.
- [approve and transfer](https://etherscan.io/address/0x37a309611e1d278cddc341e479957ec8bc6256ce#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy whose EIP-1967 implementation slot holds MUSD 0x37a30961...56ce (MYieldToOne over M0's common ERC20Extended, ERC3009 and ERC712Extended). permit has a v, r, s overload (ERC20ExtendedUpgradeable line 81) and a bytes overload (line 92); transferWithAuthorization and receiveWithAuthorization each have bytes, r+vs and v, r, s overloads (ERC3009Upgradeable lines 67-127 and 130-190); cancelAuthorization the same three. The bytes overloads call _revertIfInvalidSignature(signer, digest, bytes) (ERC712ExtendedUpgradeable 138-146): ECDSA first, then SignatureChecker.isValidERC1271Signature with the whole signature. The r+vs and v, r, s overloads (lines 176-178, 188-196) call SignatureChecker.validateECDSASignature only: plain ecrecover (SignatureChecker line 190), the result compared with the named signer (line 259). Under EIP-8151 a holder whose account has real code no longer recovers, so the v, r, s and r+vs overloads revert for it; the bytes overloads work if its code answers ERC-1271. approve (line 67) and transfer (line 97) act for msg.sender with no signature. The token is not paused at the block. The ProxyAdmin 0x685e7f8c...9ac9, owned by 0x7701f4fa...c280, can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: every signed path lost: the bytes-signature permit and authorizations ask the holder through ERC-1271 with the whole signature after ECDSA fails (ERC712ExtendedUpgradeable 138-146), so only the v, r, s and r+vs overloads stop.
- Ruled out: a fixed gas amount on the recovery: SignatureChecker calls Solidity's plain ecrecover (line 190).
- Ruled out: a signature checked again later: each signed function acts in the same call; nobody relies on the signature afterwards. cancelAuthorization's v, r, s overloads also stop, but an authorization signed before the holder takes real code stops recovering anyway.
- Ruled out: the held value as the exposure: the address holds about $1,931 of priced tokens; the holders' balances make up the 10,647,070.90 mUSD supply, and nothing of theirs locks since approve and transfer stay open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
