---
id: losttrishore-b64dcdf9-signed-shortcut-lost
format: 2
title: Relayed transfers stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a signer who moves its own account to real code loses the relayed path; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  name: LostTRIShore
  code: verified
  code_url: https://etherscan.io/address/0xb64dcdf9e339091e917c1728d31c8849f34821ba#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5d4bc6ea2e35d22e65dfcb09679bad08e8c2a71d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders and the owner to call the contract directly, not through the relayer, once their accounts take
  real code.
evidence_level: source
checks:
- id: erc721
  source: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  file: LostTRIShore.sol
  line: 2051
  has: abstract contract WithLimitedSupply is ERC721Enumerable {
  says: the contract is an ERC-721 collection with a limited supply
  for:
  - what
- id: entry
  source: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  file: LostTRIShore.sol
  line: 2124
  has: contract LostTRIShore is  ContextMixin,  NativeMetaTransaction, Ownable,
  says: the collection inherits the relayed-call entry NativeMetaTransaction
  for:
  - what
- id: entry-body
  source: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  file: LostTRIShore.sol
  lines:
  - 404
  - 438
  has: function executeMetaTransaction(
  says: executeMetaTransaction checks the signature, bumps the nonce and calls the contract; it reads no pause,
    window or cap
  for:
  - what
- id: ecrecover
  source: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  file: LostTRIShore.sol
  lines:
  - 468
  - 475
  has: ecrecover(
  says: verify recovers the signer with ecrecover and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  file: LostTRIShore.sol
  lines:
  - 417
  - 420
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the recovered address must equal the userAddress named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay-append
  source: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  file: LostTRIShore.sol
  line: 433
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call carries the signer's address appended to the calldata
  for:
  - justification
  - what
- id: context-mixin
  source: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  file: LostTRIShore.sol
  line: 487
  has: if (msg.sender == address(this)) {
  says: the appended address is used only when the contract calls itself; otherwise the sender is msg.sender
  for:
  - evidence-2
- id: msgsender
  source: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  file: LostTRIShore.sol
  line: 2265
  has: return ContextMixin.msgSender();
  says: _msgSender is the relayed signer or the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  file: LostTRIShore.sol
  line: 1514
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom accepts the holder by direct call or by relayed signature alike, with no pause check
  for:
  - action
  - evidence-2
  - what
- id: approve-all
  source: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  file: LostTRIShore.sol
  line: 1495
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll takes the same sender either way
  for:
  - evidence-2
  - what
- id: owner-gate
  source: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  file: LostTRIShore.sol
  line: 644
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner functions accept the owner by direct call or by relayed signature
  for:
  - action
  - evidence-2
  - what
- id: pause-mint-only
  source: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  file: LostTRIShore.sol
  line: 2160
  has: require(!paused, "Contract is paused");
  says: paused is checked in the sale functions (claim here, also lines 2170 and 2183), not on the relayed path
  for:
  - what
- id: mint-price
  source: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  file: LostTRIShore.sol
  line: 2176
  has: msg.value >= getTokenPrice(),
  says: ETH the contract receives is mint payments
  for:
  - notes
- id: withdraw
  source: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  file: LostTRIShore.sol
  line: 2300
  has: '(bool success, ) = payable(paymentAddress).call{value: address(this).balance}("");'
  says: the owner sends the whole ETH balance to the payment address
  for:
  - notes
- id: owner
  call: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  fn: owner()(address)
  is: '0x5d4bc6ea2e35d22e65dfcb09679bad08e8c2a71d'
  says: the owner, who can use owner functions directly or by relayed signature
  for:
  - action
- id: owner-code
  code: '0x5d4bc6ea2e35d22e65dfcb09679bad08e8c2a71d'
  is: empty
  says: the owner is an account without real code, so it still signs today
  for:
  - notes
- id: minted
  call: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  fn: tokenCount()(uint256)
  is: 83
  says: 83 tokens have been minted at this address, so holders exist who can use the relayed path
  for:
  - what
- id: domain
  call: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  fn: getDomainSeperator()(bytes32)
  is: '0x34831f5d61d0f5f9faf8615376c9302699d1c4ae171aeaa1d3e5b9b8686367da'
  says: the EIP-712 domain was set in the constructor, so signatures can verify
  for:
  - what
- id: selector-meta
  selector: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the relayed-call entry
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
- id: no-1271-shifted
  bytecode: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  has: 2c4d74fc
  absent: true
  says: nor in the shifted form some compilers emit
  for:
  - evidence-1
- id: paused
  call: '0xb64dcdf9e339091e917c1728d31c8849f34821ba'
  fn: paused()(bool)
  is: false
  says: the sale is not paused at the block; the flag does not gate the relayed path either way
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b64dcdf9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Relayed transfers stop for holders whose
    accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (LostTRIShore.sol:460-476) checks ecrecover only; _msgSender (2264-2265, 487) lets transfers, approvals and onlyOwner (644) run by direct call; no pause on that path"
  claims: "b53bcadfd901c130aa2d6ad53a16b265c512d137973becf0452b9e44841e74b5"
related: []
---

## What happens

This NFT collection lets a holder or its owner act through a relayer with an ECDSA signature. A signer whose account takes real code loses that path; an EIP-7702 delegation keeps working, and a direct call does the same act. The path is live: tokens exist and no pause guards it.

## Evidence

- [verify](https://etherscan.io/address/0xb64dcdf9e339091e917c1728d31c8849f34821ba#code) requires ecrecover to return the user named in executeMetaTransaction; the code has no ERC-1271 check.
- [Transfers, approvals and owner calls](https://etherscan.io/address/0xb64dcdf9e339091e917c1728d31c8849f34821ba#code) take their sender from the relayed call or from the direct caller alike.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 404-438) builds a MetaTransaction from the user's stored nonce, requires verify (460-476): userAddress is not zero and equals ecrecover of the EIP-712 hash. It then bumps the nonce and calls this contract with the user's address appended (432-433). The override _msgSender (2264-2265) returns that appended address when the caller is the contract itself (487), else msg.sender. ERC-721 transferFrom, safeTransferFrom, approve and setApprovalForAll and the onlyOwner modifier (644) use _msgSender, so each relayed act is also open by a direct call from the same account. The domain separator is set once in the constructor (2147). No pause, window or cap sits on executeMetaTransaction or on transfers; paused gates only claim, mint and mintTotalOf.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify compares ecrecover only (lines 468-475); the source has no isValidSignature, and the code has neither 0x1626ba7e nor its shifted form.
- Ruled out: a signed mint or claim: claim, mint and mintTotalOf use msg.sender (lines 760, 2222), which is the contract itself in a relayed call, and the contract implements no onERC721Received, so a relayed mint reverts.
- Ruled out: a proxy implementation: the address is deployed with a constructor (lines 2138-2157), has no public initializer, and its own tokens are minted here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
