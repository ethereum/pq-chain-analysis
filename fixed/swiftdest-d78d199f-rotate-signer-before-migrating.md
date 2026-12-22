---
id: swiftdest-d78d199f-rotate-signer-before-migrating
format: 2
title: SwiftDest auction orders stop if the Taraz signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Relayers submit the signer's signature; the guardian can point auctionVerifier at a new verifier if the signer migrates.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-21
block: 26680000
contract:
  address: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  name: "SwiftDest"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd78d199f8c402e7b5cc2abe278df0412400a3bae#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 13
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the guardian point auctionVerifier at a new verifier before the Taraz signer's account takes real code.
evidence_level: source
sources:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: drivers send fulfillOrder and cannot make the Taraz signer vouch, but the contract's guardian, an account with no code, replaces auctionVerifier by a direct setAuctionConfig (SwiftDest.sol 583); a failed fulfillOrder reverts before the driver pays. Read by #4320."
related: []
checks:
- id: fulfill
  source: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  file: src/swift/SwiftDest.sol
  line: 60
  has: "function fulfillOrder("
  says: a solver fulfills an order on the destination chain with fulfillOrder
  for: [what, evidence-1]
- id: limit
  source: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  file: src/swift/SwiftDest.sol
  line: 131
  has: "if (params.auctionMode != uint8(AuctionMode.LIMIT_ORDER)) {"
  says: fulfillSimple fulfills limit orders without a signed message
  for: [what, notes]
- id: verify
  source: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  file: src/swift/SwiftDest.sol
  line: 68
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = IWormhole(auctionVerifier).parseAndVerifyVM(encodedVm);"
  says: fulfillOrder verifies its message through auctionVerifier
  for: [what, evidence-1, justification]
- id: payment
  source: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  file: src/swift/SwiftDest.sol
  line: 352
  has: "IERC20(params.tokenOut).safeTransfer(params.destAddr, fulfillAmount);"
  says: fulfillOrder pays the order's recipient
  for: [what, evidence-1]
- id: taraz
  call: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  fn: auctionVerifier()(address)
  is: "0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8"
  says: auctionVerifier is the Taraz verifier
  for: [what, evidence-2]
- id: signer
  call: "0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8"
  fn: tarazSigner()(address)
  is: "0x7aec8515478a3e7dd1534d47abe8853577fa67ae"
  says: the Taraz verifier compares the recovered signer with this fixed address
  for: [what, evidence-2]
- id: ecdsa
  source: "0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8"
  file: src/swift/TarazVerifier.sol
  line: 53
  has: "address signer = ecrecover(vm.hash, v, sig.r, sig.s);"
  says: the verifier recovers the signature with ecrecover
  for: [what, evidence-2, justification]
- id: compare
  source: "0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8"
  file: src/swift/TarazVerifier.sol
  line: 59
  has: "if (signer != tarazSigner) {"
  says: any signer other than tarazSigner makes the message invalid
  for: [what, evidence-2, justification]
- id: immutable
  source: "0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8"
  file: src/swift/TarazVerifier.sol
  line: 16
  has: "address public immutable tarazSigner;"
  says: the verifier's signer is fixed at deployment
  for: [what, notes]
- id: setter
  source: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  file: src/swift/SwiftDest.sol
  line: 583
  has: "function setAuctionConfig(address _auctionVerifier, uint16 _auctionChainId, bytes32 _auctionAddr) public {"
  says: the guardian can point auctionVerifier at a new verifier
  for: [action, justification, evidence-3]
- id: guardianset
  source: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  file: src/swift/SwiftDest.sol
  line: 584
  has: "if (msg.sender != guardian) {"
  says: only the guardian can call setAuctionConfig
  for: [action, evidence-3]
- id: guardian
  call: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  fn: guardian()(address)
  is: "0xb4cdc16e6afcca48b6fade7302b6590c664dca5a"
  says: the guardian is an account with no code
  for: [action, notes]
- id: guardianlive
  nonce: "0xb4cdc16e6afcca48b6fade7302b6590c664dca5a"
  is: 10
  says: the guardian has sent ten transactions and is a live account
  for: [notes]
- id: signercode
  code: "0x7aec8515478a3e7dd1534d47abe8853577fa67ae"
  is: empty
  says: the Taraz signer has no code at the block
  for: [notes]
- id: live
  call: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  fn: paused()(bool)
  is: false
  says: the contract is not paused, so fulfillments are live
  for: [what]
- id: wormhole
  call: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  fn: wormhole()(address)
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: the Wormhole core is fixed in the contract
  for: [what, notes]
- id: rescue
  source: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  file: src/swift/SwiftDest.sol
  line: 263
  has: "function rescue(bytes memory encodedVm) public {"
  says: the guardian-only rescue path verifies through the fixed Wormhole core
  for: [notes]
- id: rescueonly
  source: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  file: src/swift/SwiftDest.sol
  line: 264
  has: "if (msg.sender != guardian) {"
  says: only the guardian sends rescue
  for: [notes]
- id: settle
  source: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  file: src/swift/SwiftDest.sol
  line: 242
  has: "if (truncateAddress(params.destAddr) != msg.sender) {"
  says: only the order's recipient settles a staged payout
  for: [whose]
- id: pending
  source: "0xd78d199f8c402e7b5cc2abe278df0412400a3bae"
  file: src/swift/SwiftDest.sol
  line: 254
  has: "netAmount = pendingAmounts[orderHash];"
  says: settleWithPayload pays the recipient the staged amount
  for: [whose]
---

## What happens

SwiftDest fulfills Mayan Swift auction orders after a Taraz verifier checks a message against one fixed signer, recovered by ECDSA. If that signer's account takes real code, auction orders stop until the guardian points auctionVerifier at a new verifier. Limit orders need no signature.

## Evidence

- [SwiftDest](https://etherscan.io/address/0xd78d199f8c402e7b5cc2abe278df0412400a3bae#code) verifies fulfillOrder through `auctionVerifier` before paying the order's recipient.
- The [Taraz verifier](https://etherscan.io/address/0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8#code) recovers the signature with ecrecover and requires the immutable signer 0x7aec…67ae.
- [SwiftDest](https://etherscan.io/address/0xd78d199f8c402e7b5cc2abe278df0412400a3bae#code)'s guardian replaces `auctionVerifier` by a direct `setAuctionConfig` call.

## Reviewer notes

### Mechanism

`fulfillOrder` (line 60) calls `IWormhole(auctionVerifier).parseAndVerifyVM(encodedVm)` (line 68) and requires the result valid; the verifier is the Taraz verifier (0x2cba4739), which recovers the first signature with `ecrecover` (TarazVerifier line 53) and rejects any signer other than the immutable `tarazSigner` (line 59, 0x7aec8515). Under EIP-8151 a signer account with real code recovers no address, so fulfillOrder reverts for every auction order until the verifier is replaced; it reverts before the solver pays, and `fulfillSimple` still fills limit orders without a signature. The guardian calls `setAuctionConfig` (SwiftDest line 583, only guardian) to point `auctionVerifier` at a new verifier; the other Wormhole-core path is `rescue` (line 263), which only the guardian sends. The contract holds staged payouts and dust (0.0087 ETH, 0.085 USDT, dust stETH): `settleWithPayload` pays a staged amount only to the order's recipient (lines 242, 254).

### Checks

- Read at block 26,680,000: SwiftDest is not a proxy, not paused, holds 0.0087 ETH and 0.085 USDT (value.usd 13); auctionVerifier is 0x2cba4739, tarazSigner 0x7aec8515 (an account with no code), guardian 0xb4cdc16e (an account with nonce 10).
- The Taraz verifier's card (tarazverifier-2cba4739-fixed-signer) covers the verifier; this card covers the SwiftDest consumer, whose guardian can switch it.
- The seven verified SwiftDest copies in fixed/ have the same auctionVerifier path; the seven decompiled SwiftDest copies in findings/ use the fixed Wormhole core instead.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-21: #4320 (second reader): only auction orders need the signature; covered, moved to fixed/.
