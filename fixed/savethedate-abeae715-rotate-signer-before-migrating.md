---
id: savethedate-abeae715-rotate-signer-before-migrating
format: 2
title: Discount passes fail if the owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  name: SaveTheDate
  code: verified
  code_url: https://etherscan.io/address/0xabeae71534eb56b46ab363e87d6bd2993ea75a33#code
  copies: 1
  upgradeable: 'no'
  admin: '0x610402fc768f179712aa567d3fb0b2c99c4dd335'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a key that signs the passes before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  file: SaveTheDate.sol
  line: 2666
  has: return (owner() == ECDSA.recover(hash, tokenDate.pass));
  says: the pass is recovered with ECDSA and must be the owner's
  for:
  - action
  - evidence-1
  - justification
  - what
- id: discount
  source: '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  file: SaveTheDate.sol
  lines:
  - 2464
  - 2467
  has: tokenPrice = _dropTiers[dropSeries].discountedPrice;
  says: a random date with a valid pass is charged the discounted price, else the regular price
  for:
  - evidence-1
  - what
- id: zero
  source: '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  file: SaveTheDate.sol
  lines:
  - 577
  - 579
  has: if (signer == address(0)) {
  says: a zero result of ecrecover is an invalid signature
  for:
  - what
- id: throw
  source: '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  file: SaveTheDate.sol
  lines:
  - 432
  - 433
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts
  for:
  - what
- id: suspended
  call: '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  fn: suspendedSale()(bool)
  is: false
  says: the sale is not suspended
  for:
  - what
- id: suspendline
  source: '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  file: SaveTheDate.sol
  line: 2456
  has: require(suspendedSale == false, "The sale is suspended");
  says: mintDate stops only when the sale is suspended
  for:
  - what
- id: suspendset
  source: '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  file: SaveTheDate.sol
  line: 2257
  has: function setSuspendedSale(bool suspended) external onlyOwner
  says: only the owner can suspend the sale
  for:
  - notes
- id: avail
  call: '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  fn: availableTokenCount()(uint256)
  is: 17750
  says: 17,750 tokens are left for sale
  for:
  - what
- id: phase
  source: '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  file: SaveTheDate.sol
  line: 2457
  has: // require(salesPhase == SalesPhase.Presale || salesPhase == SalesPhase.Public, "Sale is not active");
  says: mintDate does not check the sale phase
  for:
  - what
- id: phasenow
  call: '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  fn: salesPhase()(uint8)
  is: 0
  says: the sale phase is Locked
  for:
  - notes
- id: minted
  call: '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  fn: tokenCount()(uint256)
  is: 0
  says: nothing has been minted
  for:
  - notes
- id: owner
  call: '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  fn: owner()(address)
  is: '0x610402fc768f179712aa567d3fb0b2c99c4dd335'
  says: the owner, whose key signs the passes
  for:
  - evidence-2
  - justification
- id: ownercode
  code: '0x610402fc768f179712aa567d3fb0b2c99c4dd335'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x610402fc768f179712aa567d3fb0b2c99c4dd335'
  is: 76
  says: the owner has sent 76 transactions
  for:
  - notes
- id: transfer
  source: '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  file: SaveTheDate.sol
  lines:
  - 736
  - 738
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and with it the pass key, to another address
  for:
  - action
  - evidence-2
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xabeae71534eb56b46ab363e87d6bd2993ea75a33'
  is: 0
  says: the contract holds no ETH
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
- who: r-abeae715, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; pass mint live (phase check commented out), simulated; full-price mint is the buyer''s
    act, so not PQ-19; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pass recovered by ECDSA.recover and compared with owner() (SaveTheDate.sol:2666), reverting on zero (432, 577); sale live: not suspended, 17,750 left, phase require commented out"
  claims: "434f6e48378bd960c7fdff9f1bb20af1f5e560802fd69f140faefc52de18fc6b"
related: []
---

## What happens

This date NFT sale discounts a random date if the buyer brings a pass the owner signed with ECDSA. If the owner's account takes real code, mints with a pass revert; an EIP-7702 delegation still works. The sale is live: not suspended, 17,750 tokens left, no phase check; full-price mints need no pass.

## Evidence

- The [verified source](https://etherscan.io/address/0xabeae71534eb56b46ab363e87d6bd2993ea75a33#code) gives the discount only when the pass recovers, with ECDSA, to the owner.
- The [owner](https://etherscan.io/address/0x610402fc768f179712aa567d3fb0b2c99c4dd335) is an account without code that can transfer ownership.

## Reviewer notes

### Mechanism

mintDate charges the tier's regular price; when tokenDate.isRandom is set, _validateDiscount hashes the date as an eth_sign message, recovers the pass with OpenZeppelin ECDSA.recover and compares it with owner(); a match charges the discounted price. ECDSA.recover reverts when ecrecover returns the zero address, so a pass from an owner whose account has real code reverts the whole mint. The signer is the owner itself: transferOwnership (onlyOwner) hands it to another address. Guards on the path at the block: suspendedSale is false (setter setSuspendedSale, owner only); availableTokenCount is 17,750; the sale-phase require is commented out, so the Locked phase does not stop mintDate; salesPhase is 0. Nothing has been minted (tokenCount 0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: _validateDiscount only compares the ECDSA result with owner() (line 2666).
- Ruled out: a fault without migration: the code gives no fixed gas to the recovery (it uses ecrecover through OpenZeppelin ECDSA, line 577).
- Ruled out: a proxy: the address is not one, and the owner is an account without code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
