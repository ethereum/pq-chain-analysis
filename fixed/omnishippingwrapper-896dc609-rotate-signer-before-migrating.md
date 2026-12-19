---
id: omnishippingwrapper-896dc609-rotate-signer-before-migrating
format: 2
title: Shipping quote signer needs a new key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed quotes stop matching once the signer's account takes real code; the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x896dc609bb609251eb8fef6fc9aa714405146ff0'
  name: OmniShippingWrapper
  code: verified
  code_url: https://etherscan.io/address/0x896dc609bb609251eb8fef6fc9aa714405146ff0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6884efd53b2650679996d3ea206d116356da08a9'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call setSigner with a new key before the signer's account takes real code.
evidence_level: source
checks:
- id: signersrc
  source: '0x896dc609bb609251eb8fef6fc9aa714405146ff0'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  lines:
  - 30
  - 31
  has: Signer used to sign the quote for shipping
  says: the stored signer signs the quote for shipping
  for:
  - what
- id: signercall
  call: '0x896dc609bb609251eb8fef6fc9aa714405146ff0'
  fn: signer()(address)
  args: []
  is: '0xee5F2601fe23F7bD4A95ebdc8ee48b853a68Dd87'
  says: the stored signer at the block
  for:
  - what
- id: shipsig
  source: '0x896dc609bb609251eb8fef6fc9aa714405146ff0'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  line: 276
  has: .recover(signature) != $signer
  says: the shipping quote check compares the recovered address with the stored signer
  for:
  - justification
  - what
- id: redeemsig
  source: '0x896dc609bb609251eb8fef6fc9aa714405146ff0'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  line: 218
  has: .recover(signature) != $signer
  says: the redeem check compares the recovered address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x896dc609bb609251eb8fef6fc9aa714405146ff0'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x896dc609bb609251eb8fef6fc9aa714405146ff0'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  lines:
  - 345
  - 346
  has: function setSigner(address newSigner) external onlyOwner
  says: setSigner replaces the stored signer and only the owner may call it
  for:
  - action
  - evidence-2
  - justification
- id: ownercall
  call: '0x896dc609bb609251eb8fef6fc9aa714405146ff0'
  fn: owner()(address)
  args: []
  is: '0x6884efd53b2650679996D3Ea206D116356dA08a9'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x6884efd53b2650679996d3ea206d116356da08a9'
  is: empty
  says: the owner account has no code
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x6884efd53b2650679996d3ea206d116356da08a9'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
  - justification
- id: signercode
  code: '0xee5f2601fe23f7bd4a95ebdc8ee48b853a68dd87'
  is: empty
  says: the stored signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0xee5f2601fe23f7bd4a95ebdc8ee48b853a68dd87'
  is: 0
  says: the stored signer account has sent no transactions
  for:
  - what
- id: noship
  source: '0x896dc609bb609251eb8fef6fc9aa714405146ff0'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  line: 63
  has: function batchPurchaseNoShipping(BatchPurchaseParams[] calldata calls, address paymentToken, address vault)
  says: the purchase without shipping takes no signature
  for:
  - notes
- id: expiry
  source: '0x896dc609bb609251eb8fef6fc9aa714405146ff0'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  line: 272
  has: if (block.timestamp > quoteExpirationTimestamp) {
  says: the shipping quote check refuses a quote only after the quote's own expiry time
  for:
  - what
- id: feesrc
  source: '0x896dc609bb609251eb8fef6fc9aa714405146ff0'
  file: src/OmniShippingWrapper/OmniShippingWrapper.sol
  lines:
  - 281
  - 285
  has: if (_omniFeeReceiver == address(0)) {
  says: the purchase with shipping refuses to run while the fee receiver is unset
  for:
  - what
- id: feecall
  call: '0x896dc609bb609251eb8fef6fc9aa714405146ff0'
  fn: omniFeeReceiver()(address)
  args: []
  is: '0xf6dF84cDC4f1a1cf98da10a96E73be1406111d98'
  says: the fee receiver is set at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r2-896dc609, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 (was LOW), INFORMATIONAL: a shipping-quote contract whose two signed entries (the shipping
    purchase and the redeem entry) accept only an ECDSA signature recovering to the stored signer; owner-only setSigner
    replaces it; the signer has no code and has never sent a transaction. The first draft did not state live/dormant;
    a fresh author added it from the guards read (no pause flag or used-quote state in the source, a quote expires
    only at its own time); the refuter (second look) agreed with no objections. The collection contracts'' own gates
    were not read. No reader corrections.'
- who: "reader-50"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeemUnlockedItems and _checkShippingSignature compare ecrecover with $signer (lines 218, 276); setSigner is onlyOwner; signer has no code or txs; only expiry and fee-receiver guards."
  claims: "c4c16f4cbdff25bf5d16ba0efe3de216de7bf6cdba87e2a828116332521777e4"
related: []
---

## What happens

The contract accepts a shipping quote only when ECDSA recovers its stored signer. If that signer takes real code, its quotes stop matching. Live at the block: the signer and fee receiver are set, and a quote expires only at its own time. The signer has no code and has sent no transactions.

## Evidence

- [redeemUnlockedItems](https://etherscan.io/address/0x896dc609bb609251eb8fef6fc9aa714405146ff0#code) requires the recovered quote signer to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x896dc609bb609251eb8fef6fc9aa714405146ff0#code) is restricted to the owner, who replaces the stored signer.

## Reviewer notes

### Mechanism

shipsig, redeemsig: each signed entry compares the ECDSA-recovered address with the stored signer. ecrec: the library recovers with ecrecover. signercall: the stored signer at the block. setter: setSigner replaces it, owner only; ownercall, ownercode, ownernonce: the owner at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: shipsig and redeemsig compare the recovered address with the stored signer directly.
- Ruled out: key-state: signercall, signercode and signernonce show a stored signer with no code and no transactions.
- Ruled out: direct-path: noship shows the purchase function without shipping takes no signature parameter.
- Ruled out: live: signercall and feecall show both set; feesrc and expiry are the guards read on the shipping quote path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
