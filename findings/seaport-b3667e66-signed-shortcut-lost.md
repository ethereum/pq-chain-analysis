---
id: seaport-b3667e66-signed-shortcut-lost
format: 2
title: Seaport offerers who move to real code need ERC-1271 to keep signed orders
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
  address: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  name: Seaport
  code: verified
  code_url: https://etherscan.io/address/0xb3667e66a812867c5a204a30e079bbb42def4304#code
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
- id: name
  call: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  fn: name()(string)
  is: Seaport
  says: the contract names itself Seaport
  for:
  - what
- id: info
  call: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  fn: information()(string,bytes32,address)
  is:
  - '1.5'
  - '0x830df7e37ae87ec94802b0b512826b9e1abc98924355b741b51176d92936ae24'
  - '0x526665820508ff3b0e7670ab0f933e14d2ac6f72'
  says: information() reports version 1.5 and conduit controller 0x5266...6f72
  for:
  - what
- id: code
  code: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  is: contract
  bytes: 22609
  says: the address holds 22,609 bytes of contract code
  for:
  - notes
- id: fulfill-sel
  selector: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  fn: fulfillBasicOrder((address,uint256,uint256,address,address,address,uint256,uint256,uint8,uint256,uint256,bytes32,uint256,bytes32,bytes32,uint256,(uint256,address)[],bytes))
  says: the contract exposes fulfillBasicOrder, which fills a signed order
  for:
  - what
- id: ecdsa
  source: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  file: seaport-core/src/lib/SignatureVerification.sol
  line: 161
  has: success := and(eq(signer, recoveredSigner), gt(signer, 0))
  says: an ECDSA signature counts only if the recovered address is the offerer and not zero
  for:
  - evidence-1
  - justification
  - what
- id: ecr-gas
  source: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  file: seaport-core/src/lib/SignatureVerification.sol
  lines:
  - 133
  - 142
  has: Ecrecover_precompile, // Call ecrecover precompile.
  says: the recovery call gets all remaining gas, not a fixed amount
  for:
  - notes
- id: fallback
  source: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  file: seaport-core/src/lib/SignatureVerification.sol
  line: 165
  has: if iszero(success) {
  says: when ECDSA does not match, the code tries ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-sel
  source: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  file: seaport-core/src/lib/SignatureVerification.sol
  line: 185
  has: mstore(selectorPtr, EIP1271_isValidSignature_selector)
  says: the fallback calls the offerer with the ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: erc1271-sig
  source: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  file: seaport-core/src/lib/SignatureVerification.sol
  lines:
  - 190
  - 199
  has: add(originalSignatureLength, EIP1271_isValidSignature_calldata_baseLength)
  says: the offerer is called with isValidSignature and the full signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271-revert
  source: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  file: seaport-core/src/lib/SignatureVerification.sol
  lines:
  - 205
  - 215
  has: if extcodesize(signer) {
  says: a signer with code that does not return the ERC-1271 magic value is refused
  for:
  - what
- id: erc1271-fail
  source: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  file: seaport-core/src/lib/SignatureVerification.sol
  lines:
  - 268
  - 280
  has: if (!success) {
  says: a failed ERC-1271 call reverts with BadContractSignature
  for:
  - what
- id: skip
  source: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  file: seaport-core/src/lib/Verifiers.sol
  lines:
  - 87
  - 93
  has: offererIsCaller := eq(offerer, caller())
  says: the signature check returns early when the offerer itself is the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: skip-return
  source: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  file: seaport-core/src/lib/Verifiers.sol
  lines:
  - 90
  - 93
  has: if (offererIsCaller) {
  says: the early return skips signature verification for the offerer's own call
  for:
  - what
- id: validate-src
  source: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  file: seaport-core/src/lib/Consideration.sol
  lines:
  - 607
  - 614
  has: function validate(
  says: the contract exposes validate, which registers an order's signature as valid
  for:
  - action
  - evidence-2
  - justification
  - what
- id: validate-sel
  selector: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  fn: validate(((address,address,(uint8,address,uint256,uint256,uint256)[],(uint8,address,uint256,uint256,uint256,address)[],uint8,uint256,uint256,bytes32,uint256,bytes32,uint256),bytes)[])
  says: the contract exposes the validate function
  for:
  - action
- id: validate-body
  source: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  file: seaport-core/src/lib/OrderValidator.sol
  lines:
  - 729
  - 733
  has: orderStatus.isValidated = true;
  says: validate checks the offerer's signature or its own call, then marks the order validated
  for:
  - evidence-2
  - what
- id: fill-skip
  source: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  file: seaport-core/src/lib/OrderValidator.sol
  lines:
  - 212
  - 215
  has: if (!orderStatus.isValidated) {
  says: fills check the signature only for an order not yet validated
  for:
  - evidence-2
  - what
- id: fill-skip-basic
  source: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  file: seaport-core/src/lib/OrderValidator.sol
  lines:
  - 107
  - 109
  has: _verifySignature(offerer, orderHash, signature);
  says: basic fills also check the signature only for an order not yet validated
  for:
  - what
- id: owner
  call: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner() function
  for:
  - what
- id: pause
  selector: '0xb3667e66a812867c5a204a30e079bbb42def4304'
  fn: pause()
  absent: true
  says: the contract has no pause() function
  for:
  - what
- id: canon
  code: '0x00000000000000adc04c56bf30ac9d3c0aaf14dc'
  is: contract
  bytes: 24367
  says: the canonical Seaport 1.5 at another address holds 24,367 bytes of different code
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
- who: r-b3667e66, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Seaport 1.5 (verified source, a separate 22,609-byte deployment with its own conduit controller):
    for 64- or 65-byte signatures SignatureVerification tries ECDSA (all remaining gas) and then asks the offerer
    via ERC-1271, while Verifiers skips the signature when offerer == msg.sender and validate marks the order valid
    so fills skip the check. An offerer whose account takes real code without ERC-1271 loses signed orders but can
    still list them by calling validate itself; accounts that answer ERC-1271 keep signed orders, and an EIP-7702
    delegation still works. PQ-19 INFORMATIONAL migration notice: nothing is locked, the contract holds $0, has
    no owner or pause, and use is not established (0 calls in 90 days). Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Seaport 1.5 tries ECDSA then ERC-1271 for offerers with code, while an offerer calling validate skips the signature; no fixed gas and no owner or pause."
  claims: "6df49b8fac9c3c9f90d66709793650e5c8dc39f9bffdb04a6cecfa7cd21e79bb"
related: []
---

## What happens

Seaport 1.5 fills signed orders: for 64- or 65-byte signatures it tries ECDSA, then asks the offerer via ERC-1271. An offerer whose account takes real code without ERC-1271 loses signed orders; calling validate itself still lists them. An EIP-7702 delegation still works. It has no owner or pause.

## Evidence

- [_assertValidSignature](https://etherscan.io/address/0xb3667e66a812867c5a204a30e079bbb42def4304#code) tries ECDSA for a 64- or 65-byte signature, then asks the offerer through ERC-1271.
- [validate](https://etherscan.io/address/0xb3667e66a812867c5a204a30e079bbb42def4304#code) marks an order valid without a signature when the offerer itself calls it; fills then skip the check.

## Reviewer notes

### Mechanism

Seaport 1.5's order checks reach Verifiers._verifySignature (Verifiers.sol lines 83-116) from OrderValidator.sol lines 107-109, 212-215 and 729-733. _verifySignature returns at once when offerer == msg.sender (Verifiers.sol lines 86-93); otherwise it derives the EIP-712 digest and calls SignatureVerification._assertValidSignature. For a 64- or 65-byte signature that calls the ecrecover precompile with all remaining gas (SignatureVerification.sol lines 133-142) and succeeds only if the recovered address is the offerer and not zero (line 161). If not, it calls isValidSignature (ERC-1271) on the offerer with the original digest and full signature (lines 165-199) and accepts the magic value; code that does not return it is refused (lines 205-215, 268-280). Under EIP-8151 ecrecover returns nothing for an offerer whose account has real code, so only the ERC-1271 call decides; an offerer whose code lacks isValidSignature loses signed orders, while an EIP-7702 delegation still recovers. The offerer can still validate its orders by calling validate itself (Consideration.sol lines 607-614), after which fills skip the signature check (OrderValidator.sol lines 107-109, 212-215).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path that keeps signed orders for an account with real code: the fallback calls isValidSignature on the offerer with the full signature (SignatureVerification.sol lines 165-199); the card limits the loss to offerers whose code does not answer it.
- Ruled out: a fixed gas amount: the ecrecover precompile and the isValidSignature call both get all remaining gas (SignatureVerification.sol lines 135, 193), so nothing fails with nobody migrating.
- Ruled out: a stored or fixed signer: the recovered address is compared with the order's offerer (SignatureVerification.sol line 161), not a stored key.
- Ruled out: a proxy, upgrade, owner or pause: the address is a standalone contract of 22,609 bytes, not upgradeable; owner() reverts and the pause() selector is absent; information() reports version 1.5 and conduit controller 0x5266....
- Ruled out: another Seaport deployment as this card's subject: the canonical Seaport 1.5 at 0x00000000000000adc04c56bf30ac9d3c0aaf14dc is a different 24,367-byte code with its own card; this address is a separate deployment with its own conduit controller.
- Ruled out: an unused implementation or retired copy: this address is not a proxy or clone; the code is live and ownerless. The dossier has no scan, use or copy leads and the row records no calls in the 90 days before the block, so use is not established.
- Ruled out: a replay or transaction lead: the dossier has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
