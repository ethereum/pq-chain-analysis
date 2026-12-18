---
id: jmiextension-d48e5655-signed-shortcut-lost
format: 2
title: USDnr holders with real code lose v, r, s and r, vs signed paths
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the v, r, s and r, vs signed ways, and only by moving its account to real code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd48e565561416de59da1050ed70b8d75e8ef28f9'
  name: JMIExtension
  code: verified
  code_url: https://etherscan.io/address/0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0#code
  proxy_of: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
  copies: 4
  family: f0476b6c95bdbbbd54c61e020df78e25
  upgradeable: 'yes'
  admin: '0x9ffe615c92635e5b36de004dd78a94c51aa04256'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1537
impact: liveness
action: Tell holders that v, r, s permits and v, r, s or r, vs authorizations stop once their account takes real
  code; bytes ones ask ERC-1271.
evidence_level: source
checks:
- id: impl
  storage: '0xd48e565561416de59da1050ed70b8d75e8ef28f9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001028a0e146d2915c509c8e019e0e5c66d3d22ae0'
  says: the proxy runs JMIExtension 0x1028a0e1...2ae0
  for:
  - what
- id: adminslot
  storage: '0xd48e565561416de59da1050ed70b8d75e8ef28f9'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000009ffe615c92635e5b36de004dd78a94c51aa04256'
  says: the proxy's admin is ProxyAdmin 0x9ffe615c...4256
  for:
  - notes
- id: pa-owner
  call: '0x9ffe615c92635e5b36de004dd78a94c51aa04256'
  fn: owner()(address)
  is: '0x469c8fdf25d7e44c68c347ebacb1f55ebb261c4c'
  says: the ProxyAdmin's owner is 0x469c8fdf...1c4c
  for:
  - notes
- id: name
  call: '0xd48e565561416de59da1050ed70b8d75e8ef28f9'
  fn: name()(string)
  is: Nerona USD
  says: the token's name is Nerona USD
  for:
  - what
- id: symbol
  call: '0xd48e565561416de59da1050ed70b8d75e8ef28f9'
  fn: symbol()(string)
  is: USDnr
  says: the token's symbol is USDnr
  for:
  - notes
- id: supply
  call: '0xd48e565561416de59da1050ed70b8d75e8ef28f9'
  fn: totalSupply()(uint256)
  is: '21777649414'
  says: '21,777.65 USDnr (6 decimals) are outstanding, held by others: the token is in use'
  for:
  - what
  - whose
- id: paused
  call: '0xd48e565561416de59da1050ed70b8d75e8ef28f9'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: permit-vrs
  source: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
  file: lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 81
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), v_, r_, s_);
  says: permit with v, r, s checks the owner named in the call with the v, r, s check
  for:
  - what
  - whose
- id: permit-bytes
  source: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
  file: lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 92
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), signature_);
  says: permit with a bytes signature checks the owner named with the bytes check
  for:
  - notes
- id: approve-direct
  source: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
  file: lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 67
  has: _approve(msg.sender, spender_, amount_);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-3
  - justification
  - what
- id: transfer-direct
  source: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
  file: lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 97
  has: _transfer(msg.sender, recipient_, amount_);
  says: transfer moves the caller's own tokens with no signature
  for:
  - evidence-3
  - justification
  - what
- id: twa-vrs
  source: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
  file: lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 118
  - 124
  has: v_,
  says: transferWithAuthorization with v, r, s checks the payer named with the v, r, s check
  for:
  - what
- id: twa-vs
  source: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
  file: lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 96
  - 101
  has: vs_
  says: transferWithAuthorization with r, vs checks the payer named with the r, vs check
  for:
  - notes
- id: twa-bytes
  source: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
  file: lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 76
  - 80
  has: signature_
  says: transferWithAuthorization with bytes checks the payer named with the bytes check
  for:
  - notes
- id: twa-act
  source: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
  file: lib/common/src/ERC3009Upgradeable.sol
  line: 245
  has: _transfer(from_, to_, value_);
  says: a valid authorization moves the named payer's tokens
  for:
  - what
  - whose
- id: chk-bytes
  source: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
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
  source: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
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
  source: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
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
  source: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
  file: lib/common/src/libs/SignatureChecker.sol
  line: 190
  has: signer = ecrecover(digest, v, r, s);
  says: ECDSA uses plain ecrecover, with no fixed gas amount
  for:
  - evidence-1
- id: match
  source: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
  file: lib/common/src/libs/SignatureChecker.sol
  line: 259
  has: 'return (signer == recoveredSigner) ? Error.NoError : Error.SignerMismatch;'
  says: the recovered address must equal the signer named
  for:
  - evidence-1
  - what
- id: erc1271-call
  source: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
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
  selector: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
  fn: permit(address,address,uint256,uint256,bytes)
  says: the deployed code has the bytes-signature permit
  for:
  - evidence-2
- id: sel-vrs-permit
  selector: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the v, r, s permit
  for:
  - notes
- id: bc-1271
  bytecode: '0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0'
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
- who: r-d48e5655, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Nerona USDnr (transparent proxy on JMIExtension): v,r,s permit and v,r,s / r,vs transfer, receive
    and cancel authorizations recover ECDSA only (internal pure); bytes forms fall back to ERC-1271; approve and
    transfer need no signature; 21,777.65 USDnr held. LOW -> INFORMATIONAL PQ-19, liveness, following the filed
    mUSD card. Refuter agreed; its action wording point applied by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

Nerona USD has 21,777.65 USDnr outstanding; holders approve or pay by direct call or by signature (permit or authorizations). Signatures given as v, r, s or r, vs are ECDSA only and fail for a holder whose account takes real code; bytes ones ask its ERC-1271. EIP-7702 delegations work.

## Evidence

- [The v, r, s and r, vs checks](https://etherscan.io/address/0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0#code) compare the ECDSA-recovered address with the holder named and ask nothing else.
- [The bytes check](https://etherscan.io/address/0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0#code) falls back to the holder's ERC-1271 with the whole signature.
- [approve and transfer](https://etherscan.io/address/0x1028a0e146d2915c509c8e019e0e5c66d3d22ae0#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy whose EIP-1967 implementation slot holds JMIExtension 0x1028a0e1...2ae0 (JMIExtension over MYieldToOne and M0's common ERC20Extended, ERC3009 and ERC712Extended); the token is Nerona USD (USDnr, 6 decimals), not paused at the block. permit has a v, r, s overload (ERC20ExtendedUpgradeable line 81) and a bytes overload (line 92); transferWithAuthorization and receiveWithAuthorization each have bytes, r+vs and v, r, s overloads (ERC3009Upgradeable lines 67-127 and 130-190); cancelAuthorization the same three. The bytes overloads call _revertIfInvalidSignature(signer, digest, bytes) (ERC712ExtendedUpgradeable 138-146): ECDSA first, then SignatureChecker.isValidERC1271Signature with the whole signature. The r+vs and v, r, s overloads (lines 176-178, 188-196) call SignatureChecker.validateECDSASignature only: plain ecrecover (SignatureChecker line 190), recovered address compared with the named holder (line 259). A holder whose account takes real code gets nothing back from ecrecover under EIP-8151, so only those overloads stop; approve (line 67) and transfer (line 97) act for msg.sender with no signature, and the bytes overloads ask its ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: every signed path lost: the bytes-signature permit and authorizations ask the holder through ERC-1271 with the whole signature after ECDSA fails (ERC712ExtendedUpgradeable 138-146), so only the v, r, s and r+vs overloads stop.
- Ruled out: a fixed gas amount on the recovery: SignatureChecker calls Solidity's plain ecrecover (line 190); the family's replay 0x7674...8031 succeeds under EIP-8151 (gas 278,845 today, 279,045 under EIP-8151).
- Ruled out: a signature checked again later: each signed function acts in the same call; nobody relies on the signature afterwards. cancelAuthorization's v, r, s and r+vs overloads also stop, but an authorization signed before the holder takes real code stops recovering anyway.
- Ruled out: the held value as the exposure: the address holds no ETH and only dust of priced tokens; the holders' balances make up the 21,777.65 USDnr supply, and nothing of theirs locks since approve and transfer stay open.
- Ruled out: other copies: the study counts 4 addresses with this code family; this card is this proxy's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
