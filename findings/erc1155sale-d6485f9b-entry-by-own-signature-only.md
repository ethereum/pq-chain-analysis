---
id: erc1155sale-d6485f9b-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code cannot sell ERC-1155 tokens here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a seller that moves its account to real code; its tokens stay in its wallet.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  name: ERC1155Sale
  code: verified
  code_url: https://etherscan.io/address/0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665#code
  copies: 1
  upgradeable: 'no'
  admin: '0x680c6dfed9c6e80afcec0224a27982f778614aad'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers to settle open bids and finish sales before moving their accounts to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: ecrecover
  source: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  file: ERC1155Sale.sol
  line: 150
  has: return ecrecover(keccak256(fullMessage), v, r, s);
  says: recover is a plain ecrecover of the eth_sign-prefixed message hash
  for:
  - evidence-1
  - evidence-2
  - what
- id: buy-sig
  source: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  file: ERC1155Sale.sol
  lines:
  - 1002
  - 1007
  has: .recover(signature.v, signature.r, signature.s) == owner,
  says: verifySignature requires the listing signature to recover to the seller named in the call
  for:
  - evidence-1
  - justification
  - what
- id: bid-sig
  source: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  file: ERC1155Sale.sol
  lines:
  - 1018
  - 1025
  has: prepareBidMessage(token, tokenId, sellerFee, nonce).recover(
  says: verifyBidSignature requires the bid signature to recover to the seller named in the call
  for:
  - evidence-2
  - justification
  - what
- id: buy-call
  source: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  file: ERC1155Sale.sol
  line: 886
  has: uint256 nonce = verifySignature(
  says: buy checks the seller's listing signature before moving tokens or paying
  for:
  - action
  - evidence-1
- id: bid-call
  source: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  file: ERC1155Sale.sol
  line: 851
  has: uint256 nonce = verifyBidSignature(
  says: bid checks the seller's bid signature before recording the bidder and its ETH
  for:
  - action
- id: recieve-call
  source: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  file: ERC1155Sale.sol
  line: 943
  has: uint256 nonce = verifyBidSignature(
  says: recieveFromBid re-checks the seller's bid signature before settling the bid
  for:
  - action
  - evidence-2
  - what
- id: recieve-move
  source: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  file: ERC1155Sale.sol
  has: preBidder,
  says: recieveFromBid moves the token from the seller to the stored bidder
  lines:
  - 964
  - 971
  for:
  - evidence-2
  - justification
- id: recieve-pay
  source: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  file: ERC1155Sale.sol
  line: 973
  has: transferEther(token, tokenId, owner, preBidderPrice, sellerFee);
  says: recieveFromBid pays the seller the stored bid price
  for:
  - evidence-2
- id: buy-move
  source: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  file: ERC1155Sale.sol
  lines:
  - 917
  - 924
  has: msg.sender,
  says: buy moves the token from the seller to the buyer
  for:
  - justification
- id: cancel
  source: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  file: ERC1155Sale.sol
  lines:
  - 986
  - 991
  has: nonceHolder.setNonce(token, tokenId, msg.sender, nonce + 1);
  says: cancel bumps the caller's nonce in the nonce holder
  for:
  - notes
- id: nh-setnonce
  source: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  file: ERC1155Sale.sol
  lines:
  - 736
  - 743
  has: public onlyOperator
  says: the source's nonce holder contract restricts setNonce to operators
  for:
  - notes
- id: isop-tp
  call: '0xdf44ced13f845fe3c02ef0b8d5263c720751cfa0'
  fn: isOperator(address)(bool)
  args:
  - '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  is: true
  says: the transfer contract counts this sale as an operator
  for:
  - evidence-3
- id: isop-nh
  call: '0x7afbac1f87240fcc6de261297941503414c4f824'
  fn: isOperator(address)(bool)
  args:
  - '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  is: true
  says: the nonce holder counts this sale as an operator
  for:
  - evidence-3
- id: tp-addr
  call: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  fn: transferProxy()(address)
  is: '0xdf44ced13f845fe3c02ef0b8d5263c720751cfa0'
  says: the sale's transfer contract is the one queried
  for:
  - evidence-3
- id: nh-addr
  call: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  fn: nonceHolder()(address)
  is: '0x7afbac1f87240fcc6de261297941503414c4f824'
  says: the sale's nonce holder is the one queried
  for:
  - evidence-3
- id: cancel-call
  call: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  data: '0x98590ef900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  is: 0x
  says: a cancel call from another account succeeds at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: no-impl
  storage: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - notes
- id: setters
  source: '0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665'
  file: ERC1155Sale.sol
  lines:
  - 403
  - 409
  has: function setBeneficiary(address payable _beneficiary) public onlyOwner {
  says: the owner's setters change the buyer fee and the beneficiary
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns no address for an account with real code and still recovers a 7702 delegation
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d6485f9b, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-171, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: ERC1155Sale (verified source, no proxy or upgrade) is not PQ-15: the seller can already void
    its bid signature without migrating by calling cancel, which bumps its nonce in the nonce holder, so the ''already
    taken back'' exclusion applies. The sale checks the seller''s own ECDSA signature in buy and recieveFromBid
    with no ERC-1271 path, so a seller whose account takes real code cannot sell or settle bids; its tokens stay
    in its wallet (nothing locked). PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL, liveness.
    Fix: settle open bids and finish sales before taking real code, or keep the EIP-7702 delegation. Refuter agreed;
    confirmed (source).'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy, bid and recieveFromBid all require an ecrecover of the seller's own signature (ERC1155Sale.sol:150, 1002-1007, 1018-1025) with no ERC-1271 path, no direct-call twin and no upgrade path; the sale is an operator of both helpers at the block, so the path is open."
  claims: "b1a6d7b6ffe7e4a8404eb2299be7222a3701a1dec382c05433e9e7d113955224"
related: []
---

## What happens

This sale sells ERC-1155 tokens when the seller's ECDSA signature recovers to the named seller; no ERC-1271 path. A seller whose account takes real code cannot sell or settle a bid here; an EIP-7702 delegation keeps working. A bid placed before the seller moves to real code cannot be settled.

## Evidence

- [buy](https://etherscan.io/address/0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665#code) requires that ecrecover of the signed price, amount and nonce returns the seller named in the call.
- [recieveFromBid](https://etherscan.io/address/0xd6485f9b06ecd4f85eeac04aa57f757a2fb11665#code) re-checks the seller's bid signature with ecrecover before moving the token and paying the seller.
- The [transfer contract](https://etherscan.io/address/0xdf44ced13f845fe3c02ef0b8d5263c720751cfa0#code) and [nonce holder](https://etherscan.io/address/0x7afbac1f87240fcc6de261297941503414c4f824#code) list this sale as an operator at the block.

## Reviewer notes

### Mechanism

StringLibrary.recover (ERC1155Sale.sol, line 150) is a plain ecrecover over the eth_sign-prefixed message. verifySignature (1002-1007) reads the nonce from nonceHolder for (token, tokenId, owner) and requires recover of prepareMessage(token, tokenId, price, selling, sellerFee, nonce) == owner; buy (875-931) calls it at 886, moves the token from owner to the buyer through transferProxy (917-924) and pays the seller (926). verifyBidSignature (1018-1026) reads the same nonce and requires recover of prepareBidMessage(token, tokenId, sellerFee, nonce) == owner; bid (841-873) calls it at 851 and stores the bidder and price (869-870); recieveFromBid (933-984) calls it at 943, moves the token from owner to the stored bidder (964-971) and pays the seller the stored price (973). Under EIP-8151 ecrecover returns no address when the recovered account has real code, so a seller with real code fails these checks and buy, bid and recieveFromBid revert; an EIP-7702 delegation still recovers. Neither isValidSignature selector is in the runtime code. cancel (986-991) bumps the caller's nonce in the nonce holder, voiding its old signed messages, so a signature another party holds can already be taken back without migrating: a migration notice, not a signature re-checked later. At the block the sale is an operator of its transfer proxy and nonce holder, so the path is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A signature another party relies on (PQ-15): the seller can already void its bid signature without migrating by calling cancel (986-991), which bumps its nonce in the nonce holder; a cancel call from another account succeeds at the block (isop-nh, cancel-call).
- Ruled out: An ERC-1271 path for a seller with real code: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy), and the source has no such call.
- Ruled out: An update path that changes the signature check: the EIP-1967 implementation slot is empty (no-impl) and the runtime code has no upgradeTo selector (no-upgrade); the owner's setters change only buyerFee and beneficiary (setters, 403-408).
- Ruled out: A direct call that sells without the seller's signature: buy and recieveFromBid both call verifySignature or verifyBidSignature (buy-call, recieve-call); cancel only bumps the caller's nonce (cancel).
- Ruled out: A different signer: the two recover calls in the source are verifySignature and verifyBidSignature, both compared with owner (buy-sig, bid-sig); no buyer or bidder signature is checked.
- Ruled out: A closed path or unused address: the address runs its own verified code, the EIP-1967 slot is empty, and both the transfer contract and the nonce holder count it as an operator at the block (isop-tp, isop-nh).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
