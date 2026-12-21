---
id: superstaterestrictedwrappedasset-f458ad24-signed-shortcut-lost
format: 2
title: Wrapped USCC holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; approve and burn by direct
  call stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf458ad24b1de7c653e8471efb0b87710b316b7d9'
  name: SuperstateRestrictedWrappedAsset
  project: 3f-protocol
  code: verified
  code_url: https://etherscan.io/address/0x9cbf36b98676567577f59531ff3f9f7151fe5e10#code
  proxy_of: '0x9cbf36b98676567577f59531ff3f9f7151fe5e10'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc1abf27242829d4c8a4de2704fa1bc3d29836fa5'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops for accounts with real code, and that approve and burn by direct call keep
  working.
evidence_level: source
checks:
- id: name
  source: '0x9cbf36b98676567577f59531ff3f9f7151fe5e10'
  file: lib/grunt/src/funds/USCC/SuperstateRestrictedWrappedAsset.sol
  line: 18
  has: contract SuperstateRestrictedWrappedAsset is WrappedAsset
  says: the code behind the proxy is the verified contract SuperstateRestrictedWrappedAsset
  for:
  - name
- id: team
  source: '0x9cbf36b98676567577f59531ff3f9f7151fe5e10'
  file: lib/grunt/src/funds/USCC/SuperstateRestrictedWrappedAsset.sol
  line: 8
  has: '@author 3F Protocol'
  says: the verified source names 3F Protocol as its author
  for:
  - project
- id: permit-fn
  source: '0x9cbf36b98676567577f59531ff3f9f7151fe5e10'
  file: lib/grunt-v1.0.0/lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: the token has a permit function
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9cbf36b98676567577f59531ff3f9f7151fe5e10'
  file: lib/grunt-v1.0.0/lib/solady/src/tokens/ERC20.sol
  line: 448
  has: staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9cbf36b98676567577f59531ff3f9f7151fe5e10'
  file: lib/grunt-v1.0.0/lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x9cbf36b98676567577f59531ff3f9f7151fe5e10'
  file: lib/grunt-v1.0.0/lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool)
  says: approve sets an allowance from the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: burn
  source: '0x9cbf36b98676567577f59531ff3f9f7151fe5e10'
  file: lib/grunt/src/funds/WrappedAsset.sol
  lines:
  - 123
  - 131
  has: _burn(from, amount);
  says: burn lets the holder unwrap its own tokens by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xf458ad24b1de7c653e8471efb0b87710b316b7d9'
  fn: totalSupply()(uint256)
  is: '257544946145'
  says: the token is in use, with a supply of 257,544.946145 wUSCC
  for:
  - evidence-3
  - what
  - whose
- id: morpho-bal
  call: '0xf458ad24b1de7c653e8471efb0b87710b316b7d9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb'
  is: '257544946145'
  says: Morpho Blue holds the whole supply
  for:
  - evidence-3
  - whose
- id: morpho-name
  source: '0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb'
  file: src/Morpho.sol
  line: 38
  has: contract Morpho is IMorphoStaticTyping
  says: the holder is the verified Morpho contract
  for:
  - evidence-3
  - whose
- id: morpho-withdraw
  source: '0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb'
  file: src/Morpho.sol
  lines:
  - 323
  - 341
  has: require(_isSenderAuthorized(onBehalf), ErrorsLib.UNAUTHORIZED);
  says: Morpho releases collateral only to the position owner or whoever it authorised
  for:
  - evidence-3
  - whose
- id: factory
  bytecode: '0xf458ad24b1de7c653e8471efb0b87710b316b7d9'
  has: 54f862fa0612a8709f6dec4a7b39af015cd4e82e
  says: the proxy code lets the factory 0x54f862fa set its implementation slot
  for:
  - admin
  - upgradeable
  - what
- id: proxy-admin
  call: '0x54f862fa0612a8709f6dec4a7b39af015cd4e82e'
  fn: adminOf(address)(address)
  args:
  - '0xf458ad24b1de7c653e8471efb0b87710b316b7d9'
  is: '0xC1abf27242829D4c8a4dE2704Fa1bC3D29836fA5'
  says: the factory records 0xc1abf272 as this proxy's admin
  for:
  - admin
  - upgradeable
  - what
- id: factory-upgrade
  source: '0x54f862fa0612a8709f6dec4a7b39af015cd4e82e'
  file: lib/solady/src/utils/ERC1967Factory.sol
  lines:
  - 112
  - 121
  has: if iszero(eq(sload(shl(96, proxy)), caller())) {
  says: the factory upgrades a proxy only when that proxy's admin calls it
  for:
  - admin
  - upgradeable
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f458ad24, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wrapped USCC proxy: permit ECDSA-only and live; approve and burn direct; upgradeable through
    the ERC1967Factory admin; Morpho Blue holds the supply for its users. PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Wrapped USCC proxy: permit ECDSA-only and live; approve and burn direct; upgradeable by the factory admin; Morpho holds the supply for users. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "b28383710fe74ce45e6151826e40fe93a89beea03a9b1b01afbc80d8d895da36"
related: []
---

## What happens

Wrapped USCC lets a holder set an allowance with a permit signed by ECDSA; the path is live and never asks an account with real code. Such a holder loses permit but still calls approve or burn itself; an EIP-7702 delegation keeps working, and the proxy admin can upgrade the code.

## Evidence

- [permit](https://etherscan.io/address/0x9cbf36b98676567577f59531ff3f9f7151fe5e10#code) recovers the signer with ecrecover and requires it to equal the owner; it has no ERC-1271 path.
- [approve and burn](https://etherscan.io/address/0x9cbf36b98676567577f59531ff3f9f7151fe5e10#code) take no signature: a holder sets an allowance or unwraps its own tokens by a direct call.
- [Morpho](https://etherscan.io/address/0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb) holds the whole supply of [Wrapped USCC](https://etherscan.io/token/0xf458ad24b1de7c653e8471efb0b87710b316b7d9), for the positions of its users.

## Reviewer notes

### Mechanism

The address is a proxy whose code lets only the factory 0x54f862fa write a storage slot; every other call is delegated to the EIP-1967 implementation 0x9cbf36b9 (SuperstateRestrictedWrappedAsset). The factory upgrades the proxy when its admin for this proxy (adminOf, 0xc1abf272, a contract) calls upgrade. permit (Solady ERC20, lines 389-461) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448), reverts unless the result equals owner (line 454), then bumps the nonce and stores the allowance. Its only guards are the deadline and the nonce; there is no pause. approve (line 186) sets the same allowance from the caller, and burn (WrappedAsset lines 123-131) burns the caller's own tokens, or another's against an allowance, and sends USCC out. Transfers need SENDER_ROLE or RECEIVER_ROLE; mints by an issuer and burns are exempt. At the block Morpho Blue holds the whole supply, released by withdrawCollateral to the position owner or whoever it authorised.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: Solady's permit only compares the ecrecover result with owner (lines 448-454); there is no isValidSignature call in the sources.
- Ruled out: a gas failure under EIP-8151 alone: the recovery forwards all gas (staticcall(gas(), 1, ...), line 448).
- Ruled out: an unused address: the proxy is initialized and in use, with a supply of 257,544,946,145 base units (6 decimals) held by Morpho Blue; the implementation 0x9cbf36b9 was removed earlier as implementation-only.
- Ruled out: funds locked: a holder whose account takes real code can still burn its own tokens by direct call; nothing depends on its signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
