---
id: usdnprotocolimpl-656cb8c6-signed-shortcut-lost
format: 2
title: USDN position owners whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: An owner loses only the signed delegation, and only by moving to real code; its direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x656cb8c6d154aad29d8771384089be5b5141f01a'
  name: UsdnProtocolImpl
  code: verified
  code_url: https://etherscan.io/address/0x271df5517a4daacb7cab988aa64d23debda4c498#code
  proxy_of: '0x271df5517a4daacb7cab988aa64d23debda4c498'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1e3e1128f6bc2264a19d7a065982696d356879c5'
value:
  usd: 1027117
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell position owners that signed delegation stops once their account takes real code; closing or transferring
  directly keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x656cb8c6d154aad29d8771384089be5b5141f01a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000271df5517a4daacb7cab988aa64d23debda4c498'
  says: the proxy runs UsdnProtocolImpl at 0x271df5517a4daacb7cab988aa64d23debda4c498
  for:
  - notes
- id: fallback
  call: '0x656cb8c6d154aad29d8771384089be5b5141f01a'
  fn: getFallbackAddress()(address)
  is: '0xd4e615ab327324E9f2bB492C42d47EE8213959c0'
  says: the proxy's fallback code is 0xd4e615ab327324e9f2bb492c42d47ee8213959c0
  for:
  - notes
- id: recover-close
  source: '0x271df5517a4daacb7cab988aa64d23debda4c498'
  file: src/UsdnProtocol/libraries/UsdnProtocolActionsUtilsLibrary.sol
  line: 527
  has: if (ECDSA.recover(digest, params.delegationSignature) != positionOwner) {
  says: a delegated close recovers the signer with ECDSA and requires the position owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-transfer
  source: '0x271df5517a4daacb7cab988aa64d23debda4c498'
  file: src/UsdnProtocol/libraries/UsdnProtocolActionsUtilsLibrary.sol
  line: 569
  has: if (ECDSA.recover(digest, delegationSignature) != positionOwner) {
  says: a delegated ownership transfer recovers the signer with ECDSA and requires the position owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: closer-bound
  source: '0x271df5517a4daacb7cab988aa64d23debda4c498'
  file: src/UsdnProtocol/libraries/UsdnProtocolConstantsLibrary.sol
  line: 122
  has: address positionOwner,address positionCloser,uint256 nonce
  says: the signed close names the delegate that may submit it and the owner's nonce
  for:
  - what
- id: direct-close
  source: '0x271df5517a4daacb7cab988aa64d23debda4c498'
  file: src/UsdnProtocol/libraries/UsdnProtocolActionsUtilsLibrary.sol
  lines:
  - 452
  - 458
  has: if (msg.sender != pos.user) {
  says: the position owner closes without a signature; only another caller needs one
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0x271df5517a4daacb7cab988aa64d23debda4c498'
  file: src/UsdnProtocol/libraries/UsdnProtocolActionsUtilsLibrary.sol
  lines:
  - 97
  - 108
  has: if (msg.sender != oldOwner) {
  says: the position owner transfers ownership without a signature; only another caller needs one
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-close
  selector: '0x271df5517a4daacb7cab988aa64d23debda4c498'
  fn: initiateClosePosition((int24,uint256,uint256),uint128,uint256,address,address,uint256,bytes,(bytes[],uint128[]),bytes)
  says: the implementation has initiateClosePosition
  for:
  - what
- id: sel-transfer
  selector: '0x271df5517a4daacb7cab988aa64d23debda4c498'
  fn: transferPositionOwnership((int24,uint256,uint256),address,bytes)
  says: the implementation has transferPositionOwnership
  for:
  - what
- id: lib-linked
  bytecode: '0x271df5517a4daacb7cab988aa64d23debda4c498'
  has: af13fa20fa5128b1ea37559d407285962a2b7ffe
  says: the implementation is linked to the library at 0xaf13fa20fa5128b1ea37559d407285962a2b7ffe
  for:
  - evidence-1
- id: lib-typehash-close
  bytecode: '0xaf13fa20fa5128b1ea37559d407285962a2b7ffe'
  has: 6383484ed8fdebcd952a8969d87c2ed5b58b3274fd7a3bac4eb020397f35e17a
  says: 'the linked library holds the close-delegation typehash: it runs the delegated close check'
  for:
  - evidence-1
- id: lib-typehash-transfer
  bytecode: '0xaf13fa20fa5128b1ea37559d407285962a2b7ffe'
  has: f47047e4e47372806731ed9f05affa846386d093aab6b685b87ac6bea0fa3f55
  says: the linked library holds the ownership-transfer delegation typehash
  for:
  - evidence-1
- id: lib-no-1271
  bytecode: '0xaf13fa20fa5128b1ea37559d407285962a2b7ffe'
  has: 1626ba7e
  absent: true
  says: the library holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: lib-no-1271-legacy
  bytecode: '0xaf13fa20fa5128b1ea37559d407285962a2b7ffe'
  has: 20c13b0b
  absent: true
  says: the library holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: impl-no-1271
  bytecode: '0x271df5517a4daacb7cab988aa64d23debda4c498'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: fallback-no-1271
  bytecode: '0xd4e615ab327324e9f2bb492c42d47ee8213959c0'
  has: 1626ba7e
  absent: true
  says: the fallback code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: deadline
  source: '0x271df5517a4daacb7cab988aa64d23debda4c498'
  file: src/UsdnProtocol/libraries/UsdnProtocolActionsLongLibrary.sol
  line: 136
  has: if (params.deadline < block.timestamp) {
  says: a close is refused after its deadline
  for:
  - notes
- id: nonce
  source: '0x271df5517a4daacb7cab988aa64d23debda4c498'
  file: src/UsdnProtocol/libraries/UsdnProtocolActionsUtilsLibrary.sol
  line: 531
  has: s._nonce[positionOwner] = nonce + 1;
  says: each used delegation raises the owner's nonce
  for:
  - notes
- id: paused
  call: '0x656cb8c6d154aad29d8771384089be5b5141f01a'
  fn: paused()(bool)
  is: false
  says: the protocol is not paused
  for:
  - evidence-3
- id: positions
  call: '0x656cb8c6d154aad29d8771384089be5b5141f01a'
  fn: getTotalLongPositions()(uint256)
  is: 27
  says: 27 long positions are open
  for:
  - evidence-3
  - what
  - whose
- id: asset
  call: '0x656cb8c6d154aad29d8771384089be5b5141f01a'
  fn: getAsset()(address)
  is: '0x7f39C581F595B53c5cb19bD0b3f8dA6c935E2Ca0'
  says: the protocol's asset is wstETH
  for:
  - evidence-3
  - whose
- id: balance
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x656cb8c6d154aad29d8771384089be5b5141f01a'
  is: 457742587127586026378
  says: the protocol holds about 457.7 wstETH
  for:
  - evidence-3
  - whose
- id: vault
  call: '0x656cb8c6d154aad29d8771384089be5b5141f01a'
  fn: getBalanceVault()(uint256)
  is: 325218087089486931926
  says: about 325.2 wstETH back the vault side (USDN holders)
  for:
  - evidence-3
  - whose
- id: long
  call: '0x656cb8c6d154aad29d8771384089be5b5141f01a'
  fn: getBalanceLong()(uint256)
  is: 131762876517138567032
  says: about 131.8 wstETH back the long positions
  for:
  - evidence-3
  - whose
- id: admin
  call: '0x656cb8c6d154aad29d8771384089be5b5141f01a'
  fn: defaultAdmin()(address)
  is: '0x1E3e1128F6bC2264a19D7a065982696d356879c5'
  says: the protocol's default admin
  for:
  - notes
- id: admin-safe
  call: '0x1e3e1128f6bc2264a19d7a065982696d356879c5'
  fn: getThreshold()(uint256)
  is: 2
  says: the default admin is a Safe with threshold 2
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-656cb8c6, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: the USDN protocol UUPS proxy in use (implementation 0x271d...c498, fallback
    0xd4e6...59c0 whose own row is removed; default admin a 2-of-n Safe 0x1e3e...79c5). initiateClosePosition and
    transferPositionOwnership accept the position owner''s ECDSA-signed delegation (OZ 5.1 recover, all gas; binds
    the position, owner, delegate, nonce, and for a close the amount, price, recipient and deadline), and skip the
    signature when the owner calls directly; no ERC-1271. INFORMATIONAL PQ-19 notice, impact liveness. Holds 457.74
    wstETH (vault 325.22, longs 131.76, fee 0.76), users'' funds; not paused, 27 open longs; one owner''s delegations
    were used 22 times. Consistent with the filed USDN token card. Refuter agreed with no objection.'
related: []
---

## What happens

The USDN protocol lets a position owner close its long position or hand it to a new owner by a direct call, or let a named delegate do it with the owner's ECDSA-signed approval. An owner whose account takes real code loses the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [The delegation checks](https://etherscan.io/address/0x271df5517a4daacb7cab988aa64d23debda4c498#code) recover the signer with ECDSA and require the position owner; the owner's account is never asked.
- [initiateClosePosition and transferPositionOwnership](https://etherscan.io/address/0x271df5517a4daacb7cab988aa64d23debda4c498#code) skip the signature when the caller is the position owner.
- [The protocol](https://etherscan.io/address/0x656cb8c6d154aad29d8771384089be5b5141f01a) is not paused, holds about 457.7 wstETH backing its vault and long sides, and has 27 open long positions.

## Reviewer notes

### Mechanism

The proxy delegates to UsdnProtocolImpl, which calls the external ActionsUtils library (linked at 0xaf13fa20fa5128b1ea37559d407285962a2b7ffe). transferPositionOwnership (library lines 79-115) lets the stored position owner call directly; any other caller must pass a delegation signature, which _verifyTransferPositionOwnershipDelegation (lines 545-574) hashes as EIP-712 with the position, old and new owner, the caller and the owner's nonce, recovers with ECDSA.recover (line 569) and requires to equal the owner. initiateClosePosition goes through _checkInitiateClosePosition (lines 452-458): the owner calls directly; another caller passes a signature checked by _verifyInitiateCloseDelegation (lines 503-532), which binds amount, minimum price, recipient, deadline, owner, caller and nonce and recovers with ECDSA (line 527). The deadline is enforced in the long-actions library (line 136). The nonce rises after each use. Neither path asks the owner's account (no ERC-1271 selector in the library, the implementation or the fallback code). Under EIP-8151 an owner whose account takes real code recovers to nothing, so delegates can no longer act for it; the owner itself still calls both functions directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector is in the library, the implementation or the fallback code 0xd4e615ab327324e9f2bb492c42d47ee8213959c0, and both delegation checks call only ECDSA.recover.
- Ruled out: a signature that gates someone else's act (rotate-signer pattern): the signer is the position owner itself, and the owner can do the same close or transfer directly (lines 98 and 452).
- Ruled out: a signature another party relies on: a delegate holds only a permission to act for the owner, who can still close or transfer itself.
- Ruled out: a path closed for good: paused() is false and 27 long positions are open at the block.
- Ruled out: an unused address: this proxy is initialized and holds the protocol's wstETH; its fallback code 0xd4e615ab327324e9f2bb492c42d47ee8213959c0 was removed as code this proxy runs, and no card for it remains in findings.
- Ruled out: a break with nobody migrating: ECDSA.recover forwards all gas and no gas amount is fixed; the dossier lists no replays for this address.
- Ruled out: consistency: the USDN token card (0xde17a000ba631c5d7c2bd9fb692efea52d90dee2) and the Rebalancer card (0xaebcc85a5594e687f6b302405e6e92d616826e03) are the same kind of notice.
- Ruled out: upgradeability: defaultAdmin() is 0x1e3e1128f6bc2264a19d7a065982696d356879c5, a Safe with threshold 2; upgrades need PROXY_UPGRADE_ROLE (holders only in logs); the notice does not depend on them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
