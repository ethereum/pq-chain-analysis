---
id: safarisurfers-1cfc23b6-signed-shortcut-lost
format: 2
title: SafariSurfers holders whose accounts take real code lose the relayed call
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the relayed meta-transaction, and only by moving its account to real code; a direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  name: SafariSurfers
  code: verified
  code_url: https://etherscan.io/address/0x1cfc23b613daa2c11062f651233cf85017d962d3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf55d864462c03cea2230bfb58254d51ee0c3b544'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call approve, transfer or burn directly; the relayed
  meta-transaction stops for them.
evidence_level: source
checks:
- id: exec-meta
  source: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 33
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the named user's signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 89
  - 105
  has: signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS )
  says: verify recovers the signer with ecrecover and compares it with the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: append
  source: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 60
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the named user appended to the calldata
  for:
  - evidence-1
  - what
- id: msg-sender
  source: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  file: contracts/common/ContextMixin.sol
  lines:
  - 5
  - 24
  has: if (msg.sender == address(this))
  says: the contract takes the sender from the end of its own calldata
  for:
  - evidence-1
  - what
- id: sender-tail
  source: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  file: contracts/common/ContextMixin.sol
  lines:
  - 10
  - 19
  has: sender := and( mload(add(array, index)), 0xffffffffffffffffffffffffffffffffffffffff )
  says: the last 20 bytes of calldata become the sender for the self-call
  for:
  - evidence-1
  - what
- id: direct-approve
  source: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 112
  - 118
  has: function approve(address to, uint256 tokenId) public virtual override
  says: approve is public and checks the caller itself as owner or approved
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 150
  - 157
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom is public and checks the caller itself as owner or approved
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approval-all
  source: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 136
  - 138
  has: function setApprovalForAll(address operator, bool approved) public virtual override
  says: setApprovalForAll sets the caller's operator approval directly
  for:
  - action
  - what
- id: direct-burn
  source: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Burnable.sol'
  lines:
  - 21
  - 25
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: burn is public and checks the caller itself as owner or approved
  for:
  - action
  - what
- id: no-1271
  selector: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  selector: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy ERC-1271 isValidSignature selector
  for:
  - what
- id: meta-selector
  selector: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the runtime code has the meta-transaction entry point
  for:
  - evidence-1
  - what
- id: approve-selector
  selector: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  fn: approve(address,uint256)
  says: the runtime code has the direct approve function
  for:
  - evidence-2
- id: transfer-selector
  selector: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  fn: transferFrom(address,address,uint256)
  says: the runtime code has the direct transferFrom function
  for:
  - evidence-2
- id: erc721
  call: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0x80ac58cd'
  is: true
  says: the contract reports the ERC-721 interface
  for:
  - evidence-3
  - what
- id: supply
  call: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  fn: totalSupply()(uint256)
  is: 37
  says: '37 tokens exist at the block: the collection is in use here'
  for:
  - evidence-3
  - what
- id: paused
  call: '0x1cfc23b613daa2c11062f651233cf85017d962d3'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1cfc23b6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SafariSurfers ERC-721: executeMetaTransaction recovers the named user with ecrecover and runs
    a self-call with the user appended, read by ContextMixin.msgSender (NativeMetaTransaction.sol 33-67, 89-105;
    ContextMixin.sol 5-24). LOW -> INFORMATIONAL PQ-19, liveness: a holder whose account takes real code loses only
    the relayed path; approve, transferFrom, setApprovalForAll and burn still work by direct call. 37 tokens in
    supply, not paused. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NativeMetaTransaction.executeMetaTransaction recovers the named user with ecrecover (lines 89-105) and runs a self-call with the user appended, which ContextMixin.msgSender reads; approve, transferFrom, setApprovalForAll and burn act for the caller directly; 37 tokens and not paused; the PQ-19 migration notice holds."
  claims: "1860f6591a03f0c378f6ef3c69589012f95a52766b50fa3af3b5bb1a986fd451"
related: []
---

## What happens

SafariSurfers is an ERC-721 collection with 37 tokens in supply. Its meta-transaction recovers the named user with ECDSA and runs a call as them to approve, transfer or burn. A user whose account has real code loses the relayed path; direct calls still work and an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x1cfc23b613daa2c11062f651233cf85017d962d3#code) requires an ECDSA recovery of the named user before it runs a call as that user.
- [approve](https://etherscan.io/address/0x1cfc23b613daa2c11062f651233cf85017d962d3#code) and transferFrom act for the caller directly, with no signature.
- [The contract](https://etherscan.io/address/0x1cfc23b613daa2c11062f651233cf85017d962d3#readContract) has 37 tokens in supply and is not paused.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from userAddress, nonces[userAddress] and functionSignature and requires verify (lines 89-105) to pass. verify requires signer != address(0) and signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS); there is no ERC-1271 branch. On success it increments nonces[userAddress] and calls address(this).call(abi.encodePacked(functionSignature, userAddress)). In that self-call ContextMixin.msgSender() (ContextMixin.sol, lines 5-24) sees msg.sender == address(this) and takes the last 20 bytes of calldata, userAddress, as the sender, which ERC721Tradable._msgSender (ERC721Tradable.sol, lines 63-71) returns as _msgSender(). approve (ERC721.sol, lines 112-118), setApprovalForAll (lines 136-138), transferFrom (lines 150-157), safeTransferFrom (lines 164-186) and burn (ERC721Burnable.sol, lines 21-25) all check _msgSender(). Under EIP-8151 ecrecover returns no address once userAddress has real code, so verify fails and the relayed call reverts; an EIP-7702 delegation still recovers. Those functions are public and use msg.sender when called directly. At the block totalSupply() is 37 and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an account with real code: verify calls only ecrecover, and the runtime code holds neither isValidSignature selector.
- Ruled out: a fixed gas amount on the recovery: the source calls the ecrecover builtin, which forwards all remaining gas; no gas operand is set.
- Ruled out: a signature another party relied on and this contract re-checks later: executeMetaTransaction verifies and uses the signature in the same call.
- Ruled out: a signature-only exit or entry: approve, setApprovalForAll, transferFrom, safeTransferFrom and burn are public and act on msg.sender when called directly; publicMint and allowListMint take a `to` argument and check msg.value (zero in the self-call, below prices[1]), and the operator functions check msg.sender, which is the contract itself during the self-call (operators(address(this)) is false).
- Ruled out: an unused contract or retired copy: totalSupply() is 37 and paused() is false at the block, and this is the only address with this code (copies 1).
- Ruled out: a second signed path: the verified source has one ecrecover call, in NativeMetaTransaction.verify.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
