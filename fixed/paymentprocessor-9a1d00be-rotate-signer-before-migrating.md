---
id: paymentprocessor-9a1d00be-rotate-signer-before-migrating
format: 2
title: NFT order cosigners must switch keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Cosigned orders fail once their cosigner has real code; new orders can name a new cosigner key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a1d00bed7cd04bcda516d721a596eb22aac6834'
  name: PaymentProcessor
  project: limit-break
  code: verified
  code_url: https://etherscan.io/address/0x9a1d00bed7cd04bcda516d721a596eb22aac6834#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell cosigning services to move open orders to a new cosigner key before moving an old cosigner's account
  to real code.
evidence_level: source
checks:
- id: team
  source: '0x9a1d00bed7cd04bcda516d721a596eb22aac6834'
  file: src/PaymentProcessor.sol
  line: 50
  has: '@author Limit Break, Inc.'
  says: the verified source names Limit Break as its author
  for:
  - project
  - what
- id: embeds
  bytecode: '0x9a1d00bed7cd04bcda516d721a596eb22aac6834'
  has: 9a1d0059f5534e7a6c6c4dae390ebd3a731bd7dc
  says: the processor's code holds the trade module's address
  for:
  - evidence-2
  - what
- id: buy
  source: '0x9a1d00bed7cd04bcda516d721a596eb22aac6834'
  file: src/PaymentProcessor.sol
  lines:
  - 801
  - 802
  has: delegateCallReplaceDomainSeparator(_moduleTrades, SELECTOR_BUY_LISTING, data)
  says: buyListing is forwarded to the trades module
  for:
  - evidence-2
  - what
- id: delegate
  source: '0x9a1d00bed7cd04bcda516d721a596eb22aac6834'
  file: src/PaymentProcessor.sol
  line: 191
  has: delegatecall(gas(), module, ptr, add(lengthWithAppendedCalldata, 4), 0, 0)
  says: the forward is a delegatecall, so the module runs on this address's storage
  for:
  - evidence-2
- id: state
  call: '0x9a1d00bed7cd04bcda516d721a596eb22aac6834'
  fn: lastPaymentMethodWhitelistId()(uint32)
  args: []
  is: '3'
  says: 'this address has its own state: three payment method whitelists were created here'
  for:
  - evidence-2
- id: cosig-call
  source: '0x9a1d0059f5534e7a6c6c4dae390ebd3a731bd7dc'
  file: src/modules/PaymentProcessorModule.sol
  lines:
  - 1564
  - 1566
  has: _verifyCosignature(context, signature, cosignature);
  says: an order that names a cosigner is checked by _verifyCosignature
  for:
  - what
- id: cosig-in-order
  source: '0x9a1d0059f5534e7a6c6c4dae390ebd3a731bd7dc'
  file: src/modules/PaymentProcessorModule.sol
  lines:
  - 1568
  - 1575
  has: cosignature.signer,
  says: the cosigner is an address inside the order the maker signs, not a stored key
  for:
  - action
  - justification
  - what
- id: cosig-ecdsa
  source: '0x9a1d0059f5534e7a6c6c4dae390ebd3a731bd7dc'
  file: src/modules/PaymentProcessorModule.sol
  line: 1657
  has: if (cosignature.signer != _ecdsaRecover(
  says: the cosignature is accepted only when ECDSA recovery returns the named cosigner
  for:
  - evidence-1
  - justification
  - what
- id: cosig-revert
  source: '0x9a1d0059f5534e7a6c6c4dae390ebd3a731bd7dc'
  file: src/modules/PaymentProcessorModule.sol
  line: 1671
  has: revert PaymentProcessor__NotAuthorizedByCosigner();
  says: a mismatch reverts the fill
  for:
  - evidence-1
- id: recover-zero
  source: '0x9a1d0059f5534e7a6c6c4dae390ebd3a731bd7dc'
  file: src/modules/PaymentProcessorModule.sol
  lines:
  - 1729
  - 1732
  has: if (signer == address(0)) {
  says: an empty recovery reverts the fill
  for:
  - evidence-1
  - justification
  - what
- id: web2
  source: '0x9a1d00bed7cd04bcda516d721a596eb22aac6834'
  file: src/PaymentProcessor.sol
  line: 697
  has: co-signer private key in a Web2 co-signing service
  says: the cosigner key is held by a co-signing service
  for:
  - action
- id: dispense
  source: '0x9a1d0059f5534e7a6c6c4dae390ebd3a731bd7dc'
  file: src/modules/PaymentProcessorModule.sol
  line: 1100
  has: IERC721(tokenAddress).transferFrom(from, to, tokenId)
  says: 'a fill moves the seller''s NFT straight to the buyer: the assets are users'''
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9a1d00be, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. Limit Break''s Payment Processor V2 runs its trades
    module 0x9a1d0059 by delegatecall in its own storage; the module checks an order''s cosigner with ECDSA only
    (lines 1640-1672), with no ERC-1271 path, and an empty recovery reverts. The cosigner is named in each order
    the maker signs rather than stored, so the fix is that new orders name a new key; PQ-17 is the closest pattern
    and the card says so. The cosignature is checked in the same fill call, so nothing breaks unless a cosigner
    moves to code: the old LOW becomes an INFORMATIONAL migration notice. The row was added when two unused modules
    were removed. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: all claims settled: _verifyCosignature takes only ECDSA, reverts on zero recovery, no ERC-1271 for the cosigner (module lines 1657-1732); checks ok at block 26438999"
  claims: "e798819097aa3867cbe5616987a5a9cf5e7638c0553a911f8361d936c2e2a35d"
related: []
---

## What happens

Limit Break's NFT payment processor fills a cosigned order only when the cosigner the maker named signs it with ECDSA. Once that cosigner's account has real code, its orders cannot be filled; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyCosignature](https://etherscan.io/address/0x9a1d0059f5534e7a6c6c4dae390ebd3a731bd7dc#code) compares the ECDSA-recovered address with the order's cosigner and has no ERC-1271 path.
- [The processor](https://etherscan.io/address/0x9a1d00bed7cd04bcda516d721a596eb22aac6834#code) runs that trade module by delegatecall with its own state.

## Reviewer notes

### Mechanism

PaymentProcessor (this address) delegatecalls buyListing and the other trades to the module 0x9a1d0059..., an immutable address in its code, so the module runs on this address's storage (lastPaymentMethodWhitelistId reads 3 here). In the module, _verifySaleApproval (and the offer variants) calls _verifyCosignature when the order names a cosigner (line 1565), and puts cosignature.signer into the maker-signed order digest (line 1573). _verifyCosignature checks expiry, taker and the destroyedCosigners flag, then requires _ecdsaRecover(...) == cosignature.signer (lines 1657-1671); _ecdsaRecover reverts when ecrecover returns zero (line 1729). Under EIP-8151 a cosigner whose account has real code recovers nothing and the fill reverts. The cosigner is not a stored key: each maker names it in the signed order, and the source describes it as a key held by a Web2 co-signing service. Rotation means new orders name a new cosigner key; open orders naming the old one must be re-signed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the cosigner: _verifyCosignature has none (lines 1641-1673); the ERC-1271 branch exists only for the maker (lines 1618-1626).
- Ruled out: a stored cosigner key or setter: Cosignature.signer is an argument inside each order, bound by the maker's signature; nothing stores a cosigner except the destroyedCosigners flag.
- Ruled out: unused implementation: this address is the processor itself, embeds the module addresses, and has its own state (lastPaymentMethodWhitelistId = 3); the modules 0x9a1d0059 and 0x9a1d0089 were removed as not used alone.
- Ruled out: a rated issue: no replay record for this address is in the study's replay table, and the recovery is called with all gas (ecrecover in Solidity, no fixed amount); the reported replay reverts only with code at the signer, which is a migration.
- Ruled out: a maker side note for the reader: _ecdsaRecover reverts on a zero recovery before the maker's ERC-1271 branch, so a maker whose real-code account validates its old ECDSA key through ERC-1271 is refused too; not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
