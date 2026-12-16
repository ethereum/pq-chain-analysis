---
id: omnishippingwrapper-8508bcd9-rotate-signer-before-migrating
format: 2
title: Shipping quote signer needs a new key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  name: OmniShippingWrapper
  code: verified
  code_url: https://etherscan.io/address/0x8508bcd923f913f58659b690898eceec8f4771fc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6884efd53b2650679996d3ea206d116356da08a9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call setSigner with a new key before the signer's account takes real code.
evidence_level: source
checks:
- id: signersrc
  source: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  lines:
  - 30
  - 31
  has: Signer used to sign the quote for shipping
  says: the contract stores a signer for the shipping quote
  for:
  - what
- id: signercall
  call: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  fn: signer()(address)
  is: '0xee5f2601fe23f7bd4a95ebdc8ee48b853a68dd87'
  says: the stored signer at the block is 0xee5F2601fe23F7bD4A95ebdc8ee48b853a68Dd87
  for:
  - what
- id: shipentry
  source: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  line: 107
  has: _checkShippingSignature(calls, shippingParamsBytes, signature);
  says: the purchase with shipping calls the shipping quote check
  for:
  - what
- id: shipsig
  source: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  line: 285
  has: if (hash.toEthSignedMessageHash().recover(signature) != $signer) {
  says: the shipping quote check compares the recovered address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: redeemsig
  source: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  line: 218
  has: if (hash.toEthSignedMessageHash().recover(signature) != $signer) {
  says: redeemUnlockedItems compares the recovered address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: redeemsig1
  source: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  line: 171
  has: if (hash.toEthSignedMessageHash().recover(signature) != $signer) {
  says: redeemUnlockedItemSingleContract compares the recovered address with the stored signer
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: ecrecerr
  source: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 88
  - 92
  has: _throwError(error);
  says: recover reverts when ecrecover yields no valid signer
  for:
  - what
- id: setter
  source: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  lines:
  - 354
  - 356
  has: function setSigner(address newSigner) external onlyOwner
  says: setSigner is restricted to the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setterwrite
  source: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  line: 355
  has: $signer = newSigner;
  says: setSigner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercall
  call: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  fn: owner()(address)
  is: '0x6884efd53b2650679996d3ea206d116356da08a9'
  says: the owner at the block is 0x6884efd53b2650679996D3Ea206D116356dA08a9
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x6884efd53b2650679996d3ea206d116356da08a9'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x6884efd53b2650679996d3ea206d116356da08a9'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0xee5f2601fe23f7bd4a95ebdc8ee48b853a68dd87'
  is: empty
  says: the stored signer account has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0xee5f2601fe23f7bd4a95ebdc8ee48b853a68dd87'
  is: 0
  says: the stored signer account has sent no transactions
  for:
  - what
- id: feecall
  call: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  fn: omniFeeReceiver()(address)
  is: '0xf6df84cdc4f1a1cf98da10a96e73be1406111d98'
  says: the fee receiver is set at the block
  for:
  - what
- id: feesrc
  source: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  line: 292
  has: if (_omniFeeReceiver == address(0)) {
  says: the signed purchase path refuses to run while the fee receiver is unset
  for:
  - notes
- id: expiry
  source: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  lines:
  - 281
  - 283
  has: if (block.timestamp > quoteExpirationTimestamp) {
  says: the shipping quote check refuses a quote only after its own expiry time
  for:
  - notes
- id: noship
  source: '0x8508bcd923f913f58659b690898eceec8f4771fc'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  line: 63
  has: function batchPurchaseNoShipping(BatchPurchaseParams[] calldata calls, address paymentToken, address vault)
  says: the purchase without shipping takes no signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8508bcd9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OmniShippingWrapper 0x8508bcd9: batchPurchaseShipping (line 107) and redeemUnlockedItemSingleContract/redeemUnlockedItems
    (lines 171, 218) require ECDSA.recover(signature) == $signer (lines 285, 218, 171; ECDSA.sol line 152 with revert
    on error); setSigner (lines 354-356) is onlyOwner and the owner 0x6884efd5 is a live EOA (nonce 689); the signer
    0xee5F2601 has no code and nonce 0. PQ-17 INFORMATIONAL migration notice (candidate, source): breaks only if
    the signer account takes real code; the owner can replace it first. Holds 0 ETH/0 priced tokens, 0 calls in
    90 days. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: three external entries recover a signer with ECDSA and compare it with the stored $signer; setSigner is onlyOwner and the owner is a live EOA; the signer has no code; the contract holds 0 ETH and 0 priced tokens with 0 calls in 90 days; checks all re-ran green at block 26,438,999."
  claims: "1e124b51abbc3274765910923fb626de472aa4a1f15ee8363fd37a49b7390e7b"
related: []
---

## What happens

Shipping quotes and redeems require an ECDSA signature recovering to the stored signer. If that signer's account takes real code, recovery fails and those calls revert until the owner replaces it. At the block the signer and fee receiver are set; the signer has no code and sent no transactions.

## Evidence

- The [verified source](https://etherscan.io/address/0x8508bcd923f913f58659b690898eceec8f4771fc#code) checks each signed quote by recovering the signer with ECDSA and comparing it with the stored signer.
- [setSigner](https://etherscan.io/address/0x8508bcd923f913f58659b690898eceec8f4771fc#code) is restricted to the owner, who can replace the stored signer.

## Reviewer notes

### Mechanism

$signer is a storage variable initialized to 0xee5F2601fe23F7bD4A95ebdc8ee48b853a68Dd87 (OmniShippingWrapper.sol line 31) and returned by signer() (lines 328-330). Three external entries check it: batchPurchaseShipping calls _checkShippingSignature (line 107), which hashes abi.encode(calls, shippingParamsBytes) (line 284) and requires recover(signature) == $signer (line 285); redeemUnlockedItemSingleContract (line 171) and redeemUnlockedItems (line 218) hash their arguments and require recover(signature) == $signer. ECDSA.recover calls ecrecover (ECDSA.sol line 152) and reverts when recovery yields no valid signer (lines 88-92). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so these checks revert; an EIP-7702 delegation still recovers. setSigner writes $signer and is onlyOwner (lines 354-356); owner() is 0x6884efd53b2650679996D3Ea206D116356dA08a9, no code, nonce 689. Other guards are the quote's own expiry (lines 170, 217, 281-283) and the fee receiver being set (lines 176-181, 222-227, 290-296); no pause or used-quote state exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the three signed entries compare the ECDSA-recovered address directly with the stored signer; no ERC-1271 call exists (shipsig, redeemsig, redeemsig1, ecrec).
- Ruled out: key-state: signer() returns 0xee5F2601fe23F7bD4A95ebdc8ee48b853a68Dd87 at the block, not zero, with no code and nonce 0; it is the value the code compares (signercall, signercode, signernonce).
- Ruled out: setter: setSigner writes $signer and is onlyOwner; owner() is 0x6884efd53b2650679996D3Ea206D116356dA08a9, no code, nonce 689, so it can replace the signer (setter, setterwrite, ownercall, ownercode, ownernonce).
- Ruled out: path-closed: signer and fee receiver are set and no pause or used-quote state exists; a quote expires only at its own timestamp (expiry, feecall, feesrc).
- Ruled out: direct-path: batchPurchaseNoShipping takes no signature but is a separate purchase without shipping, not the signed shipping or redeem entries (noship).
- Ruled out: rechecked-later: each signature is checked in the same call that uses it; no party relies on a later on-chain check.
- Ruled out: children: collection calls follow the signature check; the rejecting check is in this contract (shipentry, shipsig).
- Ruled out: activation-day break: no fixed gas amount; the Solidity ecrecover builtin forwards all gas; the study's tables hold no replay or scan lead here.
- Ruled out: unused-implementation: not a proxy, runs its own verified code, copies is 1, so this is the deployed contract itself.
- Ruled out: value-whose: the tool reads 0 ETH and 0 priced tokens at the block; whose is empty because nothing is held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
