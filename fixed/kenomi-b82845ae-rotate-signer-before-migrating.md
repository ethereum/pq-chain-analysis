---
id: kenomi-b82845ae-rotate-signer-before-migrating
format: 2
title: Kenomi's signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb82845aed5131213dea0a45fad2cce920ec332f3'
  name: Kenomi
  code: verified
  code_url: https://etherscan.io/address/0xb82845aed5131213dea0a45fad2cce920ec332f3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x34d14e2574c4f55f1d3e5f801c10d66fca02d000'
value:
  usd: 13
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before the signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xb82845aed5131213dea0a45fad2cce920ec332f3'
  file: Utils.sol
  line: 23
  has: _signer = uhash.toEthSignedMessageHash().recover(signature);
  says: the signer is recovered from an ECDSA signature
  for:
  - evidence-1
  - what
- id: compare
  source: '0xb82845aed5131213dea0a45fad2cce920ec332f3'
  file: Kenomi.sol
  line: 70
  has: _getSigner(_hashTx(msg.sender, nonce), signature) == signerAddress,
  says: the recovered address must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: buy
  source: '0xb82845aed5131213dea0a45fad2cce920ec332f3'
  file: Kenomi.sol
  line: 123
  has: external payable requireSignature(signature)
  says: buying a whitelist spot needs the signature
  for:
  - what
- id: add
  source: '0xb82845aed5131213dea0a45fad2cce920ec332f3'
  file: Kenomi.sol
  line: 81
  has: external onlyOwnerOrAdmin requireSignature(signature)
  says: listing an item needs the owner or an admin and the signature
  for:
  - what
- id: setter
  source: '0xb82845aed5131213dea0a45fad2cce920ec332f3'
  file: Utils.sol
  lines:
  - 14
  - 16
  has: function setSignerAddress(address _address) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xb82845aed5131213dea0a45fad2cce920ec332f3'
  fn: owner()(address)
  is: '0x34d14e2574c4f55f1d3e5f801c10d66fca02d000'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-eoa
  nonce: '0x34d14e2574c4f55f1d3e5f801c10d66fca02d000'
  min: 907
  says: the owner is a live account that has sent transactions
  for:
  - justification
  - what
- id: signer
  call: '0xb82845aed5131213dea0a45fad2cce920ec332f3'
  fn: signerAddress()(address)
  is: '0xa6088e933e4698169f45b61fa3592288aa36dfdb'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xa6088e933e4698169f45b61fa3592288aa36dfdb'
  is: delegation
  target: '0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0'
  says: the signer holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: auctions
  call: '0xb82845aed5131213dea0a45fad2cce920ec332f3'
  fn: getNextAuctionItemIndex()(uint256)
  is: 0
  says: no auction item exists
  for:
  - evidence-2
  - what
- id: whitelist
  call: '0xb82845aed5131213dea0a45fad2cce920ec332f3'
  fn: getNextWhiteListItemIndex()(uint256)
  is: 0
  says: no whitelist item exists
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0xb82845aed5131213dea0a45fad2cce920ec332f3'
  file: Kenomi.sol
  line: 316
  has: function withDraw() external onlyOwner {
  says: the owner withdraws the ETH without a signature
  for:
  - notes
- id: used
  tx: '0xdcd5daa2add3044a71ce284e285cc09409463f8af71c91869420397f5c025680'
  to: '0xb82845aed5131213dea0a45fad2cce920ec332f3'
  ok: true
  says: the owner listed an item with a signature in a real transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b82845ae, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Kenomi (verified): every signed call (auction and whitelist purchases) compares the ECDSA-recovered
    address with one stored signerAddress; no ERC-1271. The owner (codeless, nonce 907) replaces it with setSignerAddress.
    The signer has an EIP-7702 delegation, which still recovers, so nothing breaks unless that account takes real
    code: migration notice, LOW to INFORMATIONAL, same pattern. The card states the contract is dormant (both item
    lists empty) and that the owner can list new items. Refuter agreed; no corrections. whose left empty: 0.007
    ETH the owner can withdraw, of unestablished origin.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requireSignature compares ECDSA recover with signerAddress (Kenomi.sol:70, Utils.sol:23) on every add, update, delete, buy and bid; owner-only setSignerAddress (Utils.sol:14-16), live owner"
  claims: "ac29c7b91f06f9436f160c4b0c2150bbd96033b4b0f42e36d1ccee5f1b115d26"
related: []
---

## What happens

Kenomi lists whitelist spots and auctions; every listing, purchase and bid needs an ECDSA signature from one stored signer. It is dormant: no item is listed, the owner can list new ones with that signer. If the signer's account takes real code, signed calls fail until the owner sets a new signer.

## Evidence

- [Kenomi](https://etherscan.io/address/0xb82845aed5131213dea0a45fad2cce920ec332f3#code) checks each signed call against one stored signerAddress; the owner can replace it with setSignerAddress.
- The [signer](https://etherscan.io/address/0xa6088e933e4698169f45b61fa3592288aa36dfdb) holds an EIP-7702 delegation, which still recovers; no listing is open at the block.

## Reviewer notes

### Mechanism

The requireSignature modifier (Kenomi.sol line 70) recovers an EIP-191 signature over keccak(msg.sender, nonce) via OpenZeppelin ECDSA (Utils.sol line 23) and requires it to equal signerAddress, then increments the global nonce. Every add, update, delete, buyWhiteListItem and placeBid call uses it, so listings and purchases need the signer. setSignerAddress (Utils.sol lines 14-16) is onlyOwner; owner() is an EOA (no code, nonce 907). withDraw (line 316) lets the owner take the ETH balance without a signature, so nothing is locked. At the block no auction or whitelist item exists and nonce is 25; the signer 0xa608...dfdb holds an EIP-7702 delegation, which still recovers under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: requireSignature has none (Kenomi.sol line 70, Utils.sol line 23).
- Ruled out: funds locked behind the signature: withDraw (line 316) is onlyOwner with no signature, and no auction bid is held since no auction item exists.
- Ruled out: a break with nobody migrating: the recovery goes through the precompile with all gas forwarded by OpenZeppelin ECDSA, and the dossier lists no replay that fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
