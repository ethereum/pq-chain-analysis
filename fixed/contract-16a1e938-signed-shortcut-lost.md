---
id: contract-16a1e938-signed-shortcut-lost
format: 2
title: NFT owners whose accounts take real code lose signed private sales here
status: candidate
severity: INFORMATIONAL
justification: Only the signed private sale stops for owners with real code; accepting an offer by direct call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16a1e93815bf35a8c89ffcec3341c81b57d140cd'
  code: bytecode
  code_url: https://etherscan.io/address/0x16a1e93815bf35a8c89ffcec3341c81b57d140cd#code
  proxy_of: '0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a'
  copies: 4
  family: c5e8683e9b0aede60d31d46f5efc5559
  upgradeable: 'yes'
  admin: '0xd54ed57b1e292b7802162cf8559bb7bb0dfcb01d'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell NFT owners to sell by accepting offers or setting a buy price once their accounts take real code; signed
  private sales stop.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x16a1e93815bf35a8c89ffcec3341c81b57d140cd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c2efa5212c36b5267e6d8e9f9f85f17b5c38400a'
  says: the proxy runs implementation 0xc2efa521
  for:
  - evidence-3
- id: pa-impl
  call: '0xd54ed57b1e292b7802162cf8559bb7bb0dfcb01d'
  fn: getProxyImplementation(address)(address)
  args:
  - '0x16a1e93815bf35a8c89ffcec3341c81b57d140cd'
  is: '0xC2Efa5212c36B5267E6d8E9f9F85F17b5c38400A'
  says: the ProxyAdmin manages this proxy
  for:
  - evidence-3
- id: pa-owner
  call: '0xd54ed57b1e292b7802162cf8559bb7bb0dfcb01d'
  fn: owner()(address)
  is: '0x95a64dE707139035158c4A76F060cDc861736820'
  says: the ProxyAdmin's owner, who can upgrade the proxy
  for:
  - evidence-3
- id: owner-code
  code: '0x95a64de707139035158c4a76f060cdc861736820'
  is: empty
  says: the ProxyAdmin's owner is an account without code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x95a64de707139035158c4a76f060cdc861736820'
  min: 88
  says: the owner has sent 88 transactions
  for:
  - evidence-3
- id: sel-private
  selector: '0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a'
  fn: buyFromPrivateSaleFor(address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the signed private sale
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a'
  has: 6f5a5497fcb7364f6bad56db9aad5785b6786717424e748b8bfef6e6554cd551
  says: the code holds the EIP-712 typehash of BuyFromPrivateSale(address nftContract,uint256 tokenId,address buyer,uint256
    price,uint256 deadline)
  for:
  - evidence-1
  - justification
  - what
- id: ownerof
  bytecode: '0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a'
  has: 636352211e90602401602060405180830381865a
  says: the code reads ownerOf(tokenId) of the NFT contract
  for:
  - what
  - whose
- id: cmp
  bytecode: '0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a'
  has: 5b6001600160a01b031614612554576040517f39027716
  says: the private sale reverts with signature verification failed unless the recovered address equals the owner
    it read
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code makes no ERC-1271 call
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code makes no legacy ERC-1271 call
  for:
  - evidence-1
  - what
- id: sel-accept
  selector: '0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a'
  fn: acceptOffer(address,uint256,address,uint256)
  says: the implementation has acceptOffer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: accept-caller
  bytecode: '0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a'
  has: 3360048201526001600160a01b03918216602482015260448101849052908416906323b872dd
  says: accepting an offer calls the NFT's transferFrom with the caller as the sender
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: sel-setprice
  selector: '0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a'
  fn: setBuyPrice(address,uint256,uint256)
  says: the implementation has setBuyPrice
  for:
  - action
- id: owner-only-price
  bytecode: '0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a'
  has: 7f697d918e
  says: the code holds the error for a buy price set by someone other than the owner
  for:
  - action
- id: init
  storage: '0x16a1e93815bf35a8c89ffcec3341c81b57d140cd'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy's first slot is set, as after initialize()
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
- who: r46-16a1e938, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Foundation market fork proxy (unverified): the private sale recovers the NFT owner''s ECDSA signature;
    acceptOffer lets the owner sell by its own call. PQ-19, INFORMATIONAL from LOW; candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode private sale compares ecrecover with ownerOf, no 1271; acceptOffer transfers from msg.sender"
  claims: "aa386d8ffb736b3a8fefef437278548bc6947e3ba1ee930e122254edc7ca877e"
related: []
---

## What happens

This NFT market lets a buyer complete a private sale on the owner's ECDSA signature, which must recover to the NFT's current owner. An owner whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working, and the owner can still accept an offer by its own call.

## Evidence

- [buyFromPrivateSaleFor](https://etherscan.io/address/0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a#code) recovers the seller's signature with ecrecover and reverts unless it equals the NFT's owner; no ERC-1271 call.
- [acceptOffer](https://etherscan.io/address/0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a#code) moves the NFT from the caller to the buyer, so an owner can sell by its own call.
- The [proxy](https://etherscan.io/address/0x16a1e93815bf35a8c89ffcec3341c81b57d140cd#code) runs this code; its ProxyAdmin's owner is 0x95a6…6820, an account without code.

## Reviewer notes

### Mechanism

Proxy 0x16a1e938 (EIP-1967) delegates to unverified 0xc2efa521, a fork of Foundation's NFTMarket (selectors buyFromPrivateSale, buyFromPrivateSaleFor, acceptOffer, setBuyPrice, makeOffer; Foundation's custom errors). buyFromPrivateSaleFor (dispatch 0xb103d74f) requires the deadline within two days, reads ownerOf(tokenId) (0x2305), marks the terms used, builds the EIP-712 digest with the BuyFromPrivateSale typehash and a fixed domain separator, calls the recover routine 0x361c -> 0x449e, which STATICCALLs precompile 1 with all remaining gas (0x452b-0x4541), and at 0x2514-0x2526 reverts with 0x39027716 (signature verification failed) unless the recovered address equals that owner; then it pulls the NFT from the owner with transferFrom. acceptOffer (0x0f12 -> 0x2a7a) checks the stored offer and calls transferFrom(msg.sender, buyer, tokenId) at 0x2bb5-0x2be0, so the owner sells to an offer by its own call; setBuyPrice reverts 0x697d918e for a non-owner. Upgrades: ProxyAdmin 0xd54ed57b, owner 0x95a64de7 (no code, nonce 88).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the implementation's code.
- Ruled out: A fixed gas amount: the recovery STATICCALL passes GAS, all remaining gas.
- Ruled out: A rated finding: the signature is checked in the same call that uses it; nobody holds it and acts on it before the check.
- Ruled out: A stored signer key: the recovered address is compared with ownerOf of the NFT, the user named by the call, not a key the team holds.
- Ruled out: Path closed: the code has no pause (no paused() selector or Pausable string); proxy storage slot 0 is 1, so the proxy is initialized.
- Ruled out: Unused implementation: this row's address is the proxy users call, not the implementation.

### Questions

- Which team runs this market? The code has a getMuseeTreasury selector (by its 4-byte name), but no verified source or team page names it.
- Which other proxies run implementation 0xc2efa5212c36b5267e6d8e9f9f85f17b5c38400a? The family is listed as four addresses, none named in the dossier.
- Has anyone used this market's private sale? The study saw no transaction to it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
