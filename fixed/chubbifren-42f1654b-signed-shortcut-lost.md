---
id: chubbifren-42f1654b-signed-shortcut-lost
format: 2
title: ChubbiFren holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  name: ChubbiFren
  code: verified
  code_url: https://etherscan.io/address/0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x55256f0e4f0e6e503a38e6e31b3b44904cd8d78f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 341
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; direct transfers and approvals
  keep working.
evidence_level: source
checks:
- id: code-here
  code: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  is: contract
  bytes: 16597
  says: the code runs at this address; it is not a proxy
  for:
  - notes
- id: exec-sel
  selector: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed-call entry point is in the runtime code
  for:
  - what
- id: exec
  source: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  file: contracts/opensea/common/meta-transactions/NativeMetaTransaction.sol
  line: 34
  has: function executeMetaTransaction(
  says: the relay entry point takes a user, calldata and an ECDSA signature
  for:
  - evidence-1
  - what
- id: require-verify
  source: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  file: contracts/opensea/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 47
  - 50
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relay runs only if the signature verifies for the named user
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  file: contracts/opensea/common/meta-transactions/NativeMetaTransaction.sol
  line: 100
  has: ecrecover(
  says: the signature is checked with ecrecover
  for:
  - evidence-1
  - what
- id: recover
  source: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  file: contracts/opensea/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 105
  has: signer ==
  says: the recovered address must equal the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  file: contracts/opensea/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 62
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract then calls itself with the user's address appended
  for:
  - evidence-1
- id: ctx-self
  source: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  file: contracts/opensea/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 13
  has: if (msg.sender == address(this))
  says: the appended user is read only when the contract calls itself
  for:
  - evidence-2
  - what
- id: ctx-direct
  source: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  file: contracts/opensea/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: a direct call uses the caller as the sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: override
  source: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  file: contracts/opensea/ERC721Tradable.sol
  lines:
  - 129
  - 131
  has: return ContextMixin.msgSender();
  says: the ERC-721 functions take their sender from that context
  for:
  - evidence-2
  - what
- id: transfer-direct
  source: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: a transfer checks the sender, which is the caller on a direct call
  for:
  - action
  - evidence-2
  - what
- id: approve-direct
  source: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 116
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: an approval checks the sender, which is the caller on a direct call
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: relay-works
  call: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0xa22cb46500000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000001'
  - '0x2399799bf7f6c8cafed091c7c03878c9b8457fd65d5e3d32d6ded48a32e5fb33'
  - '0x74044f6c4eee8c1740dcfe09b57c29d2db9a9051c381b6862eb764be9174b8c4'
  - 28
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: a relayed approval signed by an account whose only code is an EIP-7702 delegation executes at the block
  for:
  - evidence-3
- id: direct-works
  call: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - true
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: 0x
  says: the same approval succeeds when that account calls directly
  for:
  - evidence-3
- id: supply
  call: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  fn: totalSupply()(uint256)
  is: '8888'
  says: 8,888 tokens exist
  for:
  - what
- id: max-supply
  call: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  fn: maxSupply()(uint256)
  is: '8888'
  says: the maximum supply is 8,888
  for:
  - what
- id: auction
  call: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  fn: isAuctionActive()(bool)
  is: false
  says: the auction is not active at the block
  for:
  - notes
- id: claiming
  call: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  fn: isClaimingActive()(bool)
  is: false
  says: claiming is not active at the block
  for:
  - notes
- id: paused
  call: '0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1'
  fn: paused()(bool)
  is: false
  says: the contract is not paused, so transfers run
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42f1654b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3 (and the relay-works check''s says): the signer 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266
    holds 23 bytes of code, an EIP-7702 delegation (0xef01008a67b5020ee254ef48e3b6a04927f39baf7e408a), at block
    26,438,999, so ''an account without code'' is false; the card should say ''an account whose only code is an
    EIP-7702 delegation'', which is what the relay check actually shows. (the card was edited after this answer)'
- who: reader-62, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ChubbiFren, verified, 16,597 bytes, not a proxy, holds nothing. Its OpenSea-style relay executeMetaTransaction
    recovers the signer with ECDSA (no ERC-1271 selector in the code) and ContextMixin reads the appended user only
    when msg.sender is the contract, otherwise the caller; that _msgSender feeds approve and transferFrom, so a
    holder whose account takes real code loses the gasless relayed transfer and approve while the direct call still
    works. PQ-19, INFORMATIONAL, liveness: a way of signing is lost, no right. The relay is live: all 8,888 of 8,888
    tokens are minted, the contract is not paused, and a signed setApprovalForAll goes through both relayed and
    directly at the block. claim() and bid() read msg.sender directly and the auction and claiming are closed at
    the block, so only transfers and approvals were ever relayed. Correction after the refuter: evidence-3 said
    the test signer has no code; 0xf39Fd6e5… holds 23 bytes, an EIP-7702 delegation (0xef01008a67…), so the bullet
    and the relay-works check now say the account''s only code is a delegation, which EIP-8151 still recovers.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires the ECDSA signer to be the named user (no ERC-1271), ContextMixin gives the caller for direct calls, and a relayed and a direct approval both succeed at the block; the EIP-7702 delegation wording is now right."
  claims: "b4921b3f1231e0fcb749ad2ff139bfca50ef7da3f0800f4b2ca96f47e925f51b"
related: []
---

## What happens

ChubbiFren is an NFT contract: a relayer runs a call for a user who signs it with ECDSA. A user whose account takes real code loses only that relayed way, and can still transfer and approve directly; an EIP-7702 delegation keeps working. All 8,888 tokens are minted and the contract is not paused.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1#code) requires the ECDSA signer to equal the user named in the call, then calls the contract as that user.
- [The sender](https://etherscan.io/address/0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1#code) is the caller for a direct call and the appended user for a relayed one, so transfers and approvals stay open.
- The [relay](https://etherscan.io/address/0x42f1654b8eeb80c96471451b1106b63d0b1a9fe1#code) runs an approval signed by an account whose only code is an EIP-7702 delegation, and the same approval goes through when that account calls directly.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 34-68) builds a meta-transaction from the user's stored nonce and the supplied calldata, requires verify (47-50), bumps the nonce and then calls address(this) with the calldata and the user's address appended (62-64). verify (90-106) requires the named user to be non-zero and to equal ecrecover of the EIP-712 digest: ECDSA only, no ERC-1271. ContextMixin.msgSender (ContentMixin.sol 6-25) reads that appended address only when the contract calls itself and returns msg.sender otherwise; ERC721Tradable._msgSender (129-131) returns it, so approve, setApprovalForAll, transferFrom and safeTransferFrom (ERC721.sol 111-185) act as the signing user when relayed and as the caller when called directly. Under EIP-8151 ecrecover returns no address for an account with real code, so verify fails for that account while a direct call from the account still passes. claim and bid read msg.sender directly, not the relayed sender, so the relay never served them; the auction and claiming are closed at the block and all 8,888 tokens are minted. A relayed approval signed by an account without code succeeds in a read-only call at the block, and the same approval succeeds when that account calls directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-check path for signers with code: verify has none (NativeMetaTransaction.sol 90-106), and the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a gas amount fixed in the code: ecrecover is the Solidity builtin and the relayed self-call forwards all gas; the dossier has no replay of this contract that fails under the change.
- Ruled out: a signature another party holds and the contract checks later: the relayed call runs at once and nothing stores the signature.
- Ruled out: a lost mint or claim: claim and bid read msg.sender directly, and both are closed at the block with 8,888 of 8,888 tokens minted.
- Ruled out: an address that is not in use: 8,888 tokens exist, the contract is not paused, and its transfer and approval paths are live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
