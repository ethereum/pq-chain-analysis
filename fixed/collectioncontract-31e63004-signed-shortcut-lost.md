---
id: collectioncontract-31e63004-signed-shortcut-lost
format: 2
title: Sheepzy NFT relayed calls stop for accounts that move to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay is lost for an account with real code; the same acts stay open by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31e630040f8a1e1da16afdd9896271fde6dfd5c4'
  name: CollectionContract
  code: verified
  code_url: https://etherscan.io/address/0x31e630040f8a1e1da16afdd9896271fde6dfd5c4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1046ce260452887a925a8ce18855e9fd2843e7d1'
value:
  usd: 325
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders and the owner to transfer, approve and manage the contract by direct call once their accounts
  take real code.
evidence_level: source
checks:
- id: relay-recover
  source: '0x31e630040f8a1e1da16afdd9896271fde6dfd5c4'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify compares the user named in the call with the ECDSA-recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x31e630040f8a1e1da16afdd9896271fde6dfd5c4'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires that signature check before it runs the call
  for:
  - evidence-1
  - what
- id: relay-sender
  source: '0x31e630040f8a1e1da16afdd9896271fde6dfd5c4'
  file: contracts/ERC721Tradable.sol
  line: 106
  has: return ContextMixin.msgSender();
  says: the contract's notion of the caller is the relayed user on a relayed call
  for:
  - what
- id: direct-sender
  source: '0x31e630040f8a1e1da16afdd9896271fde6dfd5c4'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: on a direct call the caller is msg.sender itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-check
  source: '0x31e630040f8a1e1da16afdd9896271fde6dfd5c4'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks the caller, so a holder can transfer by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-all
  source: '0x31e630040f8a1e1da16afdd9896271fde6dfd5c4'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the caller
  for:
  - action
- id: only-owner
  source: '0x31e630040f8a1e1da16afdd9896271fde6dfd5c4'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: require(owner() == _msgSender()
  says: owner functions accept the owner's direct call
  for:
  - action
  - evidence-2
  - what
- id: withdraw
  source: '0x31e630040f8a1e1da16afdd9896271fde6dfd5c4'
  file: contracts/CollectionContract.sol
  lines:
  - 129
  - 131
  has: function withdraw() public payable onlyOwner
  says: the ETH the contract holds is sale proceeds that only the owner withdraws
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x31e630040f8a1e1da16afdd9896271fde6dfd5c4'
  is: '180000000000000000'
  says: the contract holds 0.18 ETH
  for:
  - whose
- id: owner
  call: '0x31e630040f8a1e1da16afdd9896271fde6dfd5c4'
  fn: owner()(address)
  is: '0x1046ce260452887a925a8ce18855e9fd2843e7d1'
  says: the owner is a live address
  for:
  - notes
- id: owner-eoa
  code: '0x1046ce260452887a925a8ce18855e9fd2843e7d1'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: supply
  call: '0x31e630040f8a1e1da16afdd9896271fde6dfd5c4'
  fn: totalSupply()(uint256)
  is: '24'
  says: 24 tokens have been minted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31e63004, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Sheepzy NFT''s signed relay, executeMetaTransaction, accepts only an ECDSA signature from
    the named user; transfers, approvals and owner functions stay open by direct call: INFORMATIONAL under PQ-19
    (was LOW). whose is operator (sale money only the owner withdraws). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires userAddress == ecrecover (NativeMetaTransaction.sol:47,98-99); _msgSender falls back to msg.sender (ContentMixin.sol:22), so direct calls remain"
  claims: "e71d569c7872325d317533b999324951d6235ba727c341717b9b8c54a0b682b3"
related: []
---

## What happens

The Sheepzy NFT contract runs a relayed call for a user who signs it with ECDSA, and acts as that user. An account that moves to real code loses this relay; an EIP-7702 delegation keeps working. Its holders and owner keep the same acts by calling the contract directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x31e630040f8a1e1da16afdd9896271fde6dfd5c4#code) requires the user named in the call to equal the ECDSA-recovered signer.
- Transfers, approvals and owner functions check the [caller](https://etherscan.io/address/0x31e630040f8a1e1da16afdd9896271fde6dfd5c4#code), which is the sender itself on a direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the EIP-712 hash of (nonce, userAddress, functionSignature), requires userAddress == ecrecover(...) (verify, lines 89-105), bumps the nonce and calls address(this) with userAddress appended. _msgSender (ERC721Tradable.sol line 100-107) returns ContextMixin.msgSender, which reads the appended address when msg.sender is the contract itself and msg.sender otherwise (ContentMixin.sol lines 11-22). ERC721 transferFrom, safeTransferFrom, approve, setApprovalForAll and Ownable's onlyOwner all use _msgSender, so a direct call from the holder or owner does the same as the relayed call. mint uses msg.sender directly, so it is not useful through the relay. At block 26,438,999: owner 0x1046...7d1 (no code, nonce 32), 24 tokens minted, sale launched and not paused, 0.18 ETH held, which only the owner can withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: verify (lines 89-105) only compares ecrecover with userAddress.
- Ruled out: a lost act: every function reached through the relay uses _msgSender, which is msg.sender on a direct call (ContentMixin.sol lines 11-22), so nothing is locked.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas; no replay is listed for this code.
- Ruled out: a signature held by another party and checked later: the relayed call runs at once in the same transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
