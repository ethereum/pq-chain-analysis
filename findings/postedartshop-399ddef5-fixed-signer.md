---
id: postedartshop-399ddef5-fixed-signer
format: 2
title: Art shop stops selling if its pricing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the pricing key's account takes real code; the key is fixed at deployment.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x399ddef59aed518951b8e3d58234e39b8649ab1f'
  name: PostedArtShop
  code: verified
  code_url: https://etherscan.io/address/0x399ddef59aed518951b8e3d58234e39b8649ab1f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new shop with a new pricing key before moving the current pricing key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x399ddef59aed518951b8e3d58234e39b8649ab1f'
  file: src/PostedArtShop.sol
  lines:
  - 196
  - 197
  has: if (signer != pricingSigner) revert InvalidSignature();
  says: the quote's signer is recovered with ECDSA and must equal pricingSigner, else the purchase reverts
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x399ddef59aed518951b8e3d58234e39b8649ab1f'
  file: src/PostedArtShop.sol
  line: 35
  has: address public immutable pricingSigner;
  says: the pricing key is an immutable, so no function can replace it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: backend
  source: '0x399ddef59aed518951b8e3d58234e39b8649ab1f'
  file: src/PostedArtShop.sol
  line: 35
  has: // backend key that signs price quotes
  says: the pricing key is the shop's own backend key
  for:
  - action
- id: ctor
  source: '0x399ddef59aed518951b8e3d58234e39b8649ab1f'
  file: src/PostedArtShop.sol
  line: 91
  has: pricingSigner = _pricingSigner;
  says: the pricing key is set in the constructor
  for:
  - evidence-2
- id: ozrecover
  source: '0x399ddef59aed518951b8e3d58234e39b8649ab1f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 123
  - 126
  has: _throwError(error, errorArg);
  says: ECDSA.recover reverts on a recovery error
  for:
  - what
- id: ozzero
  source: '0x399ddef59aed518951b8e3d58234e39b8649ab1f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 189
  - 191
  has: if (signer == address(0)) {
  says: an empty answer from ecrecover is an invalid signature, so the purchase reverts
  for:
  - what
- id: buyer
  source: '0x399ddef59aed518951b8e3d58234e39b8649ab1f'
  file: src/PostedArtShop.sol
  lines:
  - 179
  - 183
  has: msg.sender,
  says: the quote names the buyer as msg.sender, so the buyer sends the purchase
  for:
  - what
  - whose
- id: pay
  source: '0x399ddef59aed518951b8e3d58234e39b8649ab1f'
  file: src/PostedArtShop.sol
  line: 173
  has: if (msg.value != totalPriceWei) revert InvalidMsgValue();
  says: the buyer pays the quoted price in the same transaction
  for:
  - what
  - whose
- id: signer
  call: '0x399ddef59aed518951b8e3d58234e39b8649ab1f'
  fn: pricingSigner()(address)
  is: '0x4f903261e2266eb36e9719385e2e7f456c092113'
  says: the pricing key at the block
  for:
  - evidence-2
- id: signer-eoa
  code: '0x4f903261e2266eb36e9719385e2e7f456c092113'
  is: empty
  says: the pricing key's account has no code at the block
  for:
  - justification
- id: paused
  call: '0x399ddef59aed518951b8e3d58234e39b8649ab1f'
  fn: paused()(bool)
  is: false
  says: the shop is not paused at the block
  for:
  - evidence-2
- id: minter
  call: '0x1dbd39235477987e84fc020180b7c955ea9e0329'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x399ddef59aed518951b8e3d58234e39b8649ab1f'
  is: true
  says: the shop holds MINTER_ROLE on its collection at the block
  for:
  - what
- id: shop
  source: '0x399ddef59aed518951b8e3d58234e39b8649ab1f'
  file: src/PostedArtShop.sol
  line: 12
  has: /// @notice Primary-sale shop for Posted.art NFTs.
  says: the contract is the primary-sale shop for Posted.art NFTs
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-399ddef5, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PostedArtShop (verified, not a proxy): buyAndMintWithQuote mints a Posted.art ERC-1155 against a
    price quote whose ECDSA signer must be the immutable pricingSigner; the quote binds the buyer as sender; the
    shop is unpaused and holds MINTER_ROLE. PQ-17 fixed-signer, INFORMATIONAL, impact liveness, whose users. Kept
    with unfixed: third-party under the owners'' PQ-17 ruling of 2026-12-19 (#3442, #3437): users submit the fixed
    key''s signatures and cannot make it vouch. The lead''s interim of 2026-12-21 (#4194, #209) concerns a signer
    who loses its own entry and does not change this. Author and refuter agreed; my only correction is whose users
    (checks buyer, pay).'
- who: "reader-192"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok: buyAndMintWithQuote recovers the quote's signer with ECDSA and reverts unless it is the immutable pricingSigner set in the constructor, the quote names the buyer as msg.sender, the shop is unpaused and holds MINTER_ROLE on its collection, and the key has no code at the block. Buyers send every purchase, which is the owners' PQ-17 ruling of 2026-12-19 (patterns.md, #3442/#3437): users who submit a fixed key's signatures cannot make that key vouch, so unfixed: third-party."
  claims: "95ec240f0677caa0cd995472b5a1f7879fcf166dcf3ccb022f5fef302d671d6e"
related: []
---

## What happens

Buyers mint Posted.art NFTs here with a price quote signed by one pricing key, fixed when the shop was deployed. If that key's account takes real code, every purchase reverts; an EIP-7702 delegation keeps working. The buyer sends the purchase and cannot make the key's account vouch for the quote.

## Evidence

- [buyAndMintWithQuote](https://etherscan.io/address/0x399ddef59aed518951b8e3d58234e39b8649ab1f#code) recovers the quote's signer with ECDSA and reverts unless it is pricingSigner.
- [pricingSigner](https://etherscan.io/address/0x399ddef59aed518951b8e3d58234e39b8649ab1f#code) is immutable, set in the constructor; the shop is not paused.

## Reviewer notes

### Mechanism

buyAndMintWithQuote (lines 157-237) takes the buyer's ETH (msg.value must equal totalPriceWei), builds an EIP-712 digest of a PriceQuote whose buyer is msg.sender, and recovers it with OpenZeppelin ECDSA.recover, which calls ecrecover and reverts when it returns zero. The recovered address must equal pricingSigner, an immutable set in the constructor (line 91) with no setter. On a match it consumes the buyer's nonce, sets the token's cap on the collection, mints through collection.mintTo and pays 90% (primaryFeeBps 9000) to the quote's royaltyReceiver and the rest to beneficiary. The admin functions (setBeneficiary, sweepERC20, sweepETH, pause, unpause) do not mint and cannot change the key. Under EIP-8151, a pricing key whose account has real code makes the recovery return nothing, so every purchase reverts; the buyer who sends it cannot make that account vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the quote is checked only with ECDSA.recover (line 196), no other branch.
- Ruled out: a direct path to mint without a quote: no other function of the shop calls mintTo (lines 125-155 are admin functions).
- Ruled out: a replaceable key: pricingSigner is immutable (line 35) and the contract is not a proxy; only a new deployment changes it.
- Ruled out: a key that already cannot sign: pricingSigner 0x4f90...2113 has no code and a nonce of 0 at the block, so it is presumed live.
- Ruled out: a closed path: paused() is false at the block, and the shop holds MINTER_ROLE on its collection 0x1dbd...0329.
- Ruled out: a break with nobody migrating: ECDSA.recover forwards all gas to the precompile; no fixed gas amount.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
