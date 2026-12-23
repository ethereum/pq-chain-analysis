---
id: erc1155sale-93f2a75d-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code cannot list ERC-1155 tokens on this sale
status: confirmed
severity: INFORMATIONAL
justification: Only a seller who moves its account to real code loses listing here; its tokens stay in its wallet.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  name: ERC1155Sale
  code: verified
  code_url: https://etherscan.io/address/0x93f2a75d771628856f37f256da95e99ea28aafbe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20b9049c69dea7e5d46de82ce0b33a9d5a8a0893'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell sellers that their listings here stop working once their accounts take real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  file: ERC1155Sale.sol
  line: 866
  has: require(prepareMessage(token, tokenId, price, selling, sellerFee, nonce).recover(signature.v, signature.r,
    signature.s) == owner, "incorrect signature");
  says: the recovered signer of the listing message must be the seller named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  file: ERC1155Sale.sol
  line: 188
  has: return ecrecover(keccak256(fullMessage), v, r, s);
  says: recover is a plain ecrecover of the signed-message hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buy-owner
  source: '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  file: ERC1155Sale.sol
  line: 841
  has: function buy(IERC1155 token, uint256 tokenId, address payable owner, uint256 selling, uint256 buying, uint256
    price, uint256 sellerFee, Sig memory signature) public payable {
  says: buy takes the seller (owner) as an argument
  for:
  - evidence-1
- id: move
  source: '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  file: ERC1155Sale.sol
  line: 848
  has: transferProxy.erc1155safeTransferFrom(token, owner, msg.sender, tokenId, buying, EMPTY);
  says: buy moves the tokens from the seller to the buyer through the transfer proxy
  for:
  - evidence-2
  - justification
  - what
- id: nh-guard
  source: '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  file: ERC1155Sale.sol
  line: 872
  has: nonceHolder.setCompleted(token, tokenId, owner, nonce, comp);
  says: buy records the filled amount in the nonce holder
  for:
  - what
- id: no-1271
  bytecode: '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  has: 1626ba7e
  absent: true
  says: the sale's code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  has: 20c13b0b
  absent: true
  says: the sale's code holds no legacy isValidSignature selector
  for:
  - what
- id: tp-addr
  call: '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  fn: transferProxy()(address)
  is: '0x4fee7b061c97c9c496b01dbce9cdb10c02f0a0be'
  says: the sale's transfer proxy
  for:
  - evidence-2
  - what
- id: nh-addr
  call: '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  fn: nonceHolder()(address)
  is: '0x295fe6bc5ad4bdb770d416c066626e4207e10339'
  says: the sale's nonce holder
  for:
  - what
- id: isop-tp
  call: '0x4fee7b061c97c9c496b01dbce9cdb10c02f0a0be'
  fn: isOperator(address)(bool)
  args:
  - '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  is: true
  says: the transfer proxy counts this sale as an operator
  for:
  - evidence-2
  - what
- id: isop-nh
  call: '0x295fe6bc5ad4bdb770d416c066626e4207e10339'
  fn: isOperator(address)(bool)
  args:
  - '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  is: true
  says: the nonce holder counts this sale as an operator
  for:
  - what
- id: buyer-fee
  call: '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  fn: buyerFee()(uint256)
  is: 250
  says: the buyer fee is 250 basis points at the block, so buy sends a fee to the beneficiary
  for:
  - what
- id: beneficiary
  call: '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  fn: beneficiary()(address)
  is: '0xb3dc72ada453547a3dec51867f4e1cce24d5d597'
  says: the fee goes to 0xb3dc72ad
  for:
  - what
- id: beneficiary-code
  code: '0xb3dc72ada453547a3dec51867f4e1cce24d5d597'
  is: empty
  says: the beneficiary is a plain account, so its 2,300-gas fee transfer goes through
  for:
  - what
- id: fee-send
  source: '0x93f2a75d771628856f37f256da95e99ea28aafbe'
  file: ERC1155Sale.sol
  line: 629
  has: beneficiary.transfer(beneficiaryFee);
  says: buy pays the fee to the beneficiary with a 2,300-gas transfer
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-93f2a75d-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to entry-by-own-signature-only, INFORMATIONAL PQ-21 (confirmed):
    Sellers whose accounts take real code cannot list ERC-1155 tokens; cancel only bumps the nonce. The first refuter
    was unsure on the path state; after its answer (kept as refute-before-edit.json) the card read buyerFee (250),
    the beneficiary and its code (none), so the 2,300-gas fee send goes through and the path is live; a second refuter
    agreed; the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy requires ecrecover == seller (ERC1155Sale.sol:866, 188), no isValidSignature in source or code, and both transfer proxy and nonce holder list the sale as operator at the block"
  claims: "ae13561e316c3c653899254d45db825db0e8bac578c4fb6ce4ca916e93b1c5ee"
related: []
---

## What happens

This sale gives a buyer ERC-1155 tokens only if their seller signed the price with ECDSA, never via ERC-1271. A seller whose account takes real code cannot list here; EIP-7702 delegations still work. It is live: its transfer proxy and nonce holder list it as operator; its fee goes to a plain key.

## Evidence

- [buy](https://etherscan.io/address/0x93f2a75d771628856f37f256da95e99ea28aafbe#code) requires that ecrecover of the signed price, amount and nonce returns the seller named in the call.
- The [transfer proxy](https://etherscan.io/address/0x4fee7b061c97c9c496b01dbce9cdb10c02f0a0be#code) that buy calls to move the tokens lists this sale as an operator.

## Reviewer notes

### Mechanism

buy (ERC1155Sale.sol 841-855) takes the seller as an argument, reads the listing nonce from the nonce holder (865) and requires that StringLibrary.recover of the personal_sign message 'token. tokenId. price. nonce[. fee]. value' returns that seller (866; ecrecover at 188, all gas). It checks msg.value against price times amount plus buyerFee (845), adds the amount to the filled count through the nonce holder and closes the listing when full (869-879), moves the tokens through transferProxy.erc1155safeTransferFrom (848), and pays fees and the seller (850). transferProxy and nonceHolder are set only in the constructor (836-839). The nonce holder's setters and the proxy's transfer are operator-only, so the path runs only while both count this sale as an operator.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct listing by the seller: the sale's functions are buy, cancel, owner setters for buyerFee and beneficiary, and ownership; cancel (857-862) only bumps the caller's nonce, and no function sells without the seller's signature.
- Ruled out: an ERC-1271 path: the source has no isValidSignature, and the code has neither isValidSignature selector.
- Ruled out: a rated issue: the buyer pays and the signature is checked in the same call; recover forwards all gas to the precompile.
- Ruled out: an implementation not in use: the address is a plain contract set up by its own constructor, not a proxy target.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
