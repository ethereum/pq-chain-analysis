---
id: lgartlabmarket-6e7e7d15-signed-shortcut-lost
format: 2
title: LGArtLabMarket offerers who take real code need ERC-1271 for signed orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an offerer moves its account to real code without ERC-1271; a direct validate call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  name: LGArtLabMarket
  code: verified
  code_url: https://etherscan.io/address/0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell offerers to give new account code ERC-1271 isValidSignature, or to list orders with validate from the
  account, before moving.
evidence_level: source
checks:
- id: code
  code: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  is: contract
  bytes: 24095
  says: the address holds 24,095 bytes of contract code
  for:
  - notes
- id: name
  call: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  fn: name()(string)
  is: LGArtLabMarket
  says: the contract names itself LGArtLabMarket
  for:
  - what
- id: fork
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: contracts/LGArtLabMarket.sol
  line: 8
  has: '@notice Forked from Seaport'
  says: the verified source says the contract is forked from Seaport
  for:
  - what
- id: inherit
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: contracts/LGArtLabMarket.sol
  line: 10
  has: contract LGArtLabMarket is Consideration {
  says: the contract inherits Seaport's Consideration
  for:
  - what
- id: info
  call: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  fn: information()(string,bytes32,address)
  is:
  - '1.6'
  - '0x5f5628a0f901973777a41789585f22ec0532147b69d1dba66b60f9c0a283cba6'
  - '0x00000000f9490004c11cef243f5400493c00ad63'
  says: information() reports version 1.6 and conduit controller 0x0000…Ad63
  for:
  - notes
- id: controller
  code: '0x00000000f9490004c11cef243f5400493c00ad63'
  is: contract
  says: the conduit controller reported by information() holds contract code
  for:
  - notes
- id: fulfill-sel
  selector: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  fn: fulfillBasicOrder((address,uint256,uint256,address,address,address,uint256,uint256,uint8,uint256,uint256,bytes32,uint256,bytes32,bytes32,uint256,(uint256,address)[],bytes))
  says: the contract exposes fulfillBasicOrder, which fills a signed order
  for:
  - what
- id: validate-sel
  selector: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  fn: validate(((address,address,(uint8,address,uint256,uint256,uint256)[],(uint8,address,uint256,uint256,uint256,address)[],uint8,uint256,uint256,bytes32,uint256,bytes32,uint256),bytes)[])
  says: the contract exposes validate
  for:
  - what
- id: ecdsa
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/SignatureVerification.sol
  line: 177
  has: success := and(eq(signer, recoveredSigner), gt(signer, 0))
  says: an ECDSA signature counts only if the recovered address is the offerer and not zero
  for:
  - evidence-1
  - justification
  - what
- id: zeroed
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/SignatureVerification.sol
  line: 74
  has: mstore(0, 0)
  says: scratch space starts zeroed, so an empty ecrecover result leaves the recovered signer zero
  for:
  - what
- id: ecr-gas
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/SignatureVerification.sol
  lines:
  - 147
  - 154
  has: Ecrecover_precompile, // Call ecrecover precompile.
  says: the recovery call gets all remaining gas, not a fixed amount
  for:
  - evidence-1
  - what
- id: fallback
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/SignatureVerification.sol
  line: 181
  has: if iszero(success) {
  says: when ECDSA does not match, the code tries ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-sel
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/SignatureVerification.sol
  line: 211
  has: mstore(selectorPtr, EIP1271_isValidSignature_selector)
  says: the fallback calls the offerer with the ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: erc1271-sig
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/SignatureVerification.sol
  lines:
  - 223
  - 233
  has: originalSignatureLength, EIP1271_isValidSignature_calldata_baseLength
  says: the offerer is called with isValidSignature and the full signature
  for:
  - action
  - evidence-1
  - what
- id: erc1271-revert
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/SignatureVerification.sol
  lines:
  - 239
  - 252
  has: if extcodesize(signer) {
  says: a signer with code that does not return the ERC-1271 magic value is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271-fail
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/SignatureVerification.sol
  lines:
  - 337
  - 348
  has: if (!success) {
  says: a failed ERC-1271 call reverts with BadContractSignature
  for:
  - evidence-1
  - what
- id: skip
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/Verifiers.sol
  lines:
  - 90
  - 104
  has: offererIsCaller := eq(offerer, caller())
  says: the signature check returns early when the offerer itself is the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: skip-return
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/Verifiers.sol
  lines:
  - 101
  - 104
  has: if (offererIsCaller) {
  says: the early return skips signature verification for the offerer's own call
  for:
  - evidence-2
  - justification
  - what
- id: validate-src
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/Consideration.sol
  lines:
  - 677
  - 685
  has: function validate(
  says: the contract exposes validate, which registers an order's signature as valid
  for:
  - action
  - evidence-2
  - justification
  - what
- id: validate-call
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/OrderValidator.sol
  line: 857
  has: _verifySignature(offerer, orderHash, order.signature);
  says: validate checks the offerer's signature, or its own call, then marks the order validated
  for:
  - action
  - evidence-2
  - justification
  - what
- id: validate-mark
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/OrderValidator.sol
  line: 860
  has: orderStatus.isValidated = true;
  says: validate marks the order validated after the signature check
  for:
  - evidence-2
  - what
- id: fill-skip
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/OrderValidator.sol
  lines:
  - 269
  - 276
  has: if (!orderStatus.isValidated) {
  says: fills check the signature only for an order not yet validated
  for:
  - evidence-2
  - what
- id: fill-skip-basic
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/OrderValidator.sol
  lines:
  - 115
  - 117
  has: if (!orderStatus.isValidated) {
  says: basic fills check the signature only for an order not yet validated
  for:
  - evidence-2
  - what
- id: cancel
  source: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  file: lib/seaport-core/src/lib/OrderValidator.sol
  lines:
  - 736
  - 750
  has: eq(caller(), offerer), eq(caller(), zone)
  says: only the offerer or zone can cancel an order
  for:
  - notes
- id: owner
  call: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner() function
  for:
  - what
- id: pause
  selector: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  fn: pause()
  absent: true
  says: the contract has no pause() function
  for:
  - what
- id: no-proxy
  storage: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: live
  call: '0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5'
  fn: validate(((address,address,(uint8,address,uint256,uint256,uint256)[],(uint8,address,uint256,uint256,uint256,address)[],uint8,uint256,uint256,bytes32,uint256,bytes32,uint256),bytes)[])(bool)
  args:
  - []
  is: true
  says: a validate call with no orders succeeds at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6e7e7d15, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LGArtLabMarket at 0x6e7e7d15 is a verified Seaport 1.6 fork (standalone, no proxy, no owner, no pause):
    order signatures go to ecrecover with all gas and succeed only if it equals the offerer, otherwise it calls
    the offerer through ERC-1271 with the full signature; the offerer can also validate directly (msg.sender = offerer,
    signature skipped) so fills skip the check. An offerer whose account takes real code without ERC-1271 loses
    signed orders; an EIP-7702 delegation keeps it. Holds 0 ETH/tokens. Migration notice PQ-19 INFORMATIONAL, liveness;
    refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Seaport fork: _assertValidSignature tries ECDSA then ERC-1271 for the offerer, and validate lets the offerer list orders directly; a code account without ERC-1271 loses signed orders."
  claims: "095bc8d36a2eaad5e55b7da9a04cf4bf751cbf3bbbe811f229d4617f867588ad"
related: []
---

## What happens

LGArtLabMarket, a Seaport fork, fills signed orders: it tries ECDSA, then asks the offerer via ERC-1271. An offerer whose account takes real code without ERC-1271 loses signed orders; calling validate itself still lists them. An EIP-7702 delegation still works. It has no owner or pause function.

## Evidence

- [_assertValidSignature](https://etherscan.io/address/0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5#code) tries ECDSA for a 64- or 65-byte signature, then asks the offerer through ERC-1271.
- [validate](https://etherscan.io/address/0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5#code) marks an order valid without a signature when the offerer itself calls it; fills then skip the check.

## Reviewer notes

### Mechanism

LGArtLabMarket is a Seaport 1.6 fork: LGArtLabMarket.sol lines 8-10 say it is forked from Seaport and inherits Consideration. Order checks reach Verifiers._verifySignature (lib/seaport-core/src/lib/Verifiers.sol lines 90-104) from OrderValidator.sol lines 116-117, 270-276 and 857. _verifySignature returns at once when offerer == msg.sender (lines 96-104); otherwise it derives the EIP-712 digest and calls SignatureVerification._assertValidSignature. For a 64- or 65-byte signature that calls the ecrecover precompile with all remaining gas (SignatureVerification.sol lines 147-155) and succeeds only if the recovered address equals the offerer and is not zero (line 177). If not, it calls isValidSignature (ERC-1271) on the offerer with the original digest and full signature (lines 181-233) and accepts the magic value; code that does not return it is refused (lines 239-252, 337-348). Under EIP-8151 ecrecover returns nothing for an offerer with real code, so only ERC-1271 decides; an offerer whose code lacks isValidSignature loses signed orders, while an EIP-7702 delegation still recovers. The offerer can still validate its orders by calling validate itself (Consideration.sol lines 677-685; OrderValidator.sol lines 857-860), after which fills skip the check (OrderValidator.sol lines 116-117, 270-276).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path that keeps signed orders for an account with real code: the fallback calls isValidSignature on the offerer with the full signature (SignatureVerification.sol lines 181-233); the card limits the loss to offerers whose code does not answer it.
- Ruled out: a fixed gas amount: the ecrecover precompile and the isValidSignature call both get all remaining gas (SignatureVerification.sol lines 147-155, 223-233), so nothing fails with nobody migrating.
- Ruled out: a stored or fixed signer: the recovered address is compared with the order's offerer (SignatureVerification.sol line 177), not a stored key.
- Ruled out: a signature another party holds and acts on before an on-chain check: Seaport checks the offerer's signature in the same call that fills or validates the order, and only the offerer or zone can cancel an order (OrderValidator.sol lines 736-750, 774-776).
- Ruled out: a proxy, upgrade, owner or pause: the address is a standalone contract of 24,095 bytes, not upgradeable; owner() reverts and the pause() selector is absent; information() reports version 1.6 and conduit controller 0x00000000F9490004C11Cef243f5400493c00Ad63.
- Ruled out: an unused implementation or retired copy: this address is not a proxy or clone; the code is live and ownerless. The dossier has no scan, use or copy leads and the row records no calls in the 90 days before the block.
- Ruled out: a replay or transaction lead: none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
