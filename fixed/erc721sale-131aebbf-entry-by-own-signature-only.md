---
id: erc721sale-131aebbf-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code cannot list NFTs on this sale
status: confirmed
severity: INFORMATIONAL
justification: Only a seller who moves its account to real code loses listing here; the NFT stays in its wallet.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x131aebbfe55bca0c9eaad4ea24d386c5c082dd58'
  name: ERC721Sale
  code: verified
  code_url: https://etherscan.io/address/0x131aebbfe55bca0c9eaad4ea24d386c5c082dd58#code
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
  source: '0x131aebbfe55bca0c9eaad4ea24d386c5c082dd58'
  file: ERC721Sale.sol
  line: 1783
  has: require(owner == prepareMessage(address(token), tokenId, price, sellerFee, nonce).recover(signature.v, signature.r,
    signature.s)
  says: buy requires the recovered signer of the listing message to be the token's owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-of
  source: '0x131aebbfe55bca0c9eaad4ea24d386c5c082dd58'
  file: ERC721Sale.sol
  line: 1779
  has: address payable owner = address(uint160(token.ownerOf(tokenId)));
  says: the owner compared is the token's current owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x131aebbfe55bca0c9eaad4ea24d386c5c082dd58'
  file: ERC721Sale.sol
  line: 1150
  has: return ecrecover(keccak256(fullMessage), v, r, s);
  says: recover is a plain ecrecover of the signed-message hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: move
  source: '0x131aebbfe55bca0c9eaad4ea24d386c5c082dd58'
  file: ERC721Sale.sol
  line: 1784
  has: transferProxy.erc721safeTransferFrom(token, owner, msg.sender, tokenId);
  says: buy moves the NFT from the seller to the buyer through the transfer proxy
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x131aebbfe55bca0c9eaad4ea24d386c5c082dd58'
  has: 1626ba7e
  absent: true
  says: the sale's code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x131aebbfe55bca0c9eaad4ea24d386c5c082dd58'
  has: 20c13b0b
  absent: true
  says: the sale's code holds no legacy isValidSignature selector
  for:
  - what
- id: tp-addr
  call: '0x131aebbfe55bca0c9eaad4ea24d386c5c082dd58'
  fn: transferProxy()(address)
  is: '0x4fee7b061c97c9c496b01dbce9cdb10c02f0a0be'
  says: the sale's transfer proxy is 0x4fee…a0be
  for:
  - evidence-2
  - what
- id: nh-addr
  call: '0x131aebbfe55bca0c9eaad4ea24d386c5c082dd58'
  fn: nonceHolder()(address)
  is: '0xefaefa82be8e827a15c9989417a19107ac9d54af'
  says: the sale's nonce holder is 0xefae…54af
  for:
  - what
- id: isop-tp
  call: '0x4fee7b061c97c9c496b01dbce9cdb10c02f0a0be'
  fn: isOperator(address)(bool)
  args:
  - '0x131aebbfe55bca0c9eaad4ea24d386c5c082dd58'
  is: true
  says: the transfer proxy counts this sale as an operator
  for:
  - evidence-2
  - what
- id: isop-nh
  call: '0xefaefa82be8e827a15c9989417a19107ac9d54af'
  fn: isOperator(address)(bool)
  args:
  - '0x131aebbfe55bca0c9eaad4ea24d386c5c082dd58'
  is: true
  says: the nonce holder counts this sale as an operator
  for:
  - what
- id: nonce-set
  source: '0x131aebbfe55bca0c9eaad4ea24d386c5c082dd58'
  file: ERC721Sale.sol
  line: 1786
  has: nonceHolder.setNonce(token, tokenId, nonce + 1);
  says: buy bumps the listing nonce through the nonce holder
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-131aebbf, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to entry-by-own-signature-only, INFORMATIONAL PQ-21 (confirmed):
    Sellers whose accounts take real code cannot list NFTs on this sale. A seller has no direct way to list. The
    refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy (ERC721Sale.sol:1778-1788) needs ecrecover (1150) to return ownerOf; no 1271 selector; cancel only bumps nonce; node shows both proxy and nonce holder list the sale as operator"
  claims: "14d72d764571229b6b40d31fca4294b31f5e002d7b0363e6e93b2cf25a56a698"
related: []
---

## What happens

This sale gives a buyer an NFT only if its owner signed the price with ECDSA, never via ERC-1271. A seller whose account takes real code cannot list here; an EIP-7702 delegation still works. It is live: the transfer proxy and the nonce holder it calls both count it as an operator.

## Evidence

- [buy](https://etherscan.io/address/0x131aebbfe55bca0c9eaad4ea24d386c5c082dd58#code) requires that ecrecover of the signed price and nonce returns the token's owner.
- The [transfer proxy](https://etherscan.io/address/0x4fee7b061c97c9c496b01dbce9cdb10c02f0a0be#code) that buy calls to move the NFT lists this sale as an operator.

## Reviewer notes

### Mechanism

buy (ERC721Sale.sol 1778-1788) reads the token's owner with ownerOf (1779), the listing nonce from the nonce holder (1780), checks msg.value against price plus buyerFee (1782), and requires that StringLibrary.recover of the personal_sign message 'token. tokenId. price. nonce[. fee]' returns that owner (1783; ecrecover at 1150). It then moves the NFT through transferProxy.erc721safeTransferFrom (1784), pays fees and the seller (1785), and bumps the nonce through nonceHolder.setNonce (1786). Both the transfer proxy and the nonce holder count this sale as an operator at the block. transferProxy and nonceHolder are set in the constructor (1765-1768) and no function of the sale replaces them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct listing by the seller: the sale's functions are cancel, buy and onERC721Received plus owner setters for the buyer fee and beneficiary; cancel (1770-1776) only bumps the nonce for the caller who owns the token, and no function sells without the owner's signature.
- Ruled out: an ERC-1271 path: the sale's code has neither isValidSignature selector.
- Ruled out: a rated issue: the buyer pays and the signature is checked in the same call (not a signature someone relied on earlier); recover forwards all gas to the precompile.
- Ruled out: an implementation not in use: the address is a plain contract set up by its own constructor, not a proxy target.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
